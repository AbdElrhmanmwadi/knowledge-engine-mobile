import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/localization/locale_controller.dart';
import 'core/onboarding/onboarding_provider.dart';
import 'core/theme/app_icons.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/app_button.dart';
import 'core/widgets/empty_state.dart';
import 'core/theme/theme_controller.dart';
import 'l10n/l10n.dart';
import 'features/auth/presentation/pages/forgot_password_page.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/auth/presentation/pages/reset_password_page.dart';
import 'features/auth/presentation/pages/verify_email_page.dart';
import 'features/auth/presentation/providers/auth_notifier.dart';
import 'features/onboarding/presentation/pages/onboarding_page.dart';
import 'features/projects/presentation/pages/projects_page.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';

const _supportedLocales = [
  Locale('en'),
  Locale('ar'),
];

const _localizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

/// The app's single router. Theme or language changes must not recreate it, or
/// the user would be thrown back to the first page; sign-in and sign-out only
/// re-run its redirect.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(authNotifierProvider, (_, _) => refresh.value++);
  final router = createRouter(
    hasSeenOnboarding: () =>
        ref.read(onboardingCompletedProvider).asData?.value ?? false,
    authStatus: () => ref.read(authNotifierProvider),
    refreshListenable: refresh,
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});

/// Main application widget with routing configuration
class KnowledgeEngineApp extends ConsumerWidget {
  const KnowledgeEngineApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    final onboardingCompleted = ref.watch(onboardingCompletedProvider);
    final authStatus = ref.watch(authNotifierProvider);

    if (onboardingCompleted.isLoading || authStatus == AuthStatus.unknown) {
      return MaterialApp(
        title: 'Voxora',
        locale: locale,
        localizationsDelegates: _localizationsDelegates,
        supportedLocales: _supportedLocales,
        theme: AppTheme.lightTheme(),
        darkTheme: AppTheme.darkTheme(),
        themeMode: themeMode,
        debugShowCheckedModeBanner: false,
        home: const _StartupScreen(),
      );
    }

    return MaterialApp.router(
      title: 'Voxora',
      locale: locale,
      onGenerateTitle: (context) => context.l10n.appTitle,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: _supportedLocales,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: themeMode,
      routerConfig: ref.watch(routerProvider),
      debugShowCheckedModeBanner: false,
    );
  }
}

/// Routes reachable without a session.
const Set<String> _publicPaths = {
  '/onboarding',
  '/login',
  '/register',
  '/auth/forgot-password',
  '/auth/reset-password',
  '/auth/verify-email',
};

/// GoRouter configuration
GoRouter createRouter({
  required bool Function() hasSeenOnboarding,
  required AuthStatus Function() authStatus,
  Listenable? refreshListenable,
}) => GoRouter(
  refreshListenable: refreshListenable,
  // An authenticated user must always land in the app, even if the cached
  // onboarding flag is stale from the pre-login session.
  initialLocation: authStatus() == AuthStatus.authenticated
      ? '/projects'
      : !hasSeenOnboarding()
          ? '/onboarding'
          : '/login',
  redirect: (context, state) {
    final isAuthenticated = authStatus() == AuthStatus.authenticated;
    final location = state.matchedLocation;
    final isPublic = _publicPaths.contains(location);

    if (!isAuthenticated && !isPublic) {
      return '/login';
    }
    if (isAuthenticated &&
        (location == '/login' ||
            location == '/register' ||
            location == '/onboarding')) {
      return '/projects';
    }
    return null;
  },
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: '/auth/forgot-password',
      builder: (context, state) => const ForgotPasswordPage(),
    ),
    GoRoute(
      path: '/auth/reset-password',
      builder: (context, state) =>
          ResetPasswordPage(token: state.uri.queryParameters['token']),
    ),
    GoRoute(
      path: '/auth/verify-email',
      builder: (context, state) =>
          VerifyEmailPage(token: state.uri.queryParameters['token']),
    ),
    GoRoute(
      path: '/projects',
      builder: (context, state) => const ProjectsPage(),
    ),
    for (final (path, section) in const [
      ('/dashboard', ProjectSection.chat),
      ('/files', ProjectSection.documents),
      ('/ask', ProjectSection.ask),
      ('/agent', ProjectSection.chat),
      ('/translate', ProjectSection.translate),
      ('/voice', ProjectSection.voice),
    ])
      GoRoute(
        path: path,
        builder: (context, state) {
          final projectId = state.extra as int?;
          if (projectId == null) {
            return const ProjectsPage();
          }
          return DashboardPage(projectId: projectId, initialSection: section);
        },
      ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.error)),
    body: Center(
      child: EmptyState(
        icon: AppIcons.notFound,
        title: context.l10n.routeNotFound(state.matchedLocation),
        action: AppButton(
          label: context.l10n.goToProjects,
          onPressed: () => context.go('/projects'),
        ),
      ),
    ),
  ),
);

class _StartupScreen extends StatelessWidget {
  const _StartupScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
