import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:knowledge_engine_mobile/core/network/dio_client.dart';
import 'package:knowledge_engine_mobile/core/theme/app_theme.dart';
import 'package:knowledge_engine_mobile/features/auth/presentation/pages/login_page.dart';
import 'package:knowledge_engine_mobile/features/auth/presentation/pages/register_page.dart';
import 'package:knowledge_engine_mobile/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:knowledge_engine_mobile/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:knowledge_engine_mobile/features/projects/presentation/pages/projects_page.dart';
import 'package:knowledge_engine_mobile/l10n/generated/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fakes.dart';

/// Every page, on the sizes and settings that usually break a layout. An
/// overflow throws and fails the test by itself.
void main() {
  setUp(() {
    ignoreAudioPlugins();
    SharedPreferences.setMockInitialValues({
      'recent_projects': ['7'],
    });
    FlutterSecureStorage.setMockInitialValues({});
    DioClient().dio.httpClientAdapter = FakeAdapter(
      (options) => jsonReply(200, {
        'projects': <dynamic>[],
        'files': [
          {
            'file_id': 1,
            'file_name': 'a1b2c3d4e5f6_a rather long file name of a report.pdf',
            'file_size': 123456,
            'created_at': '2026-01-02T03:04:05Z',
          },
        ],
      }),
    );
  });

  final pages = <String, Widget>{
    'login': const LoginPage(),
    'register': const RegisterPage(),
    'onboarding': const OnboardingPage(),
    'projects': const ProjectsPage(),
    for (final section in ProjectSection.values)
      section.name: DashboardPage(projectId: 7, initialSection: section),
  };
  const screens = {
    'small phone, large text': (Size(320, 568), 2.0),
    'phone': (Size(390, 844), 1.0),
    'phone in landscape': (Size(740, 340), 1.3),
    'tablet': (Size(1024, 768), 1.0),
  };

  for (final MapEntry(key: name, value: page) in pages.entries) {
    for (final MapEntry(key: screen, value: (size, scale)) in screens.entries) {
      for (final (language, theme) in [
        ('en', AppTheme.lightTheme()),
        ('ar', AppTheme.darkTheme()),
      ]) {
        testWidgets('$name fits: $screen, $language', (tester) async {
          tester.view
            ..physicalSize = size
            ..devicePixelRatio = 1;
          tester.platformDispatcher.textScaleFactorTestValue = scale;
          addTearDown(tester.view.reset);
          addTearDown(tester.platformDispatcher.clearAllTestValues);
          final semantics = tester.ensureSemantics();

          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp(
                theme: theme,
                locale: Locale(language),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: page,
              ),
            ),
          );
          for (var i = 0; i < 5; i++) {
            await tester.pump(const Duration(milliseconds: 300));
          }
          if (scale == 1) {
            await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
            await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
            await expectLater(tester, meetsGuideline(textContrastGuideline));
          }
          semantics.dispose();
          // Dispose the page and let its providers' last timers run.
          await tester.pumpWidget(const SizedBox());
          await tester.pump(const Duration(seconds: 1));
        });
      }
    }
  }
}
