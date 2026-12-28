import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/onboarding/onboarding_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/brand_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_settings_sheet.dart';
import '../../../../l10n/l10n.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  static const _storageKey = 'hasSeenOnboarding';
  static const _slideCount = 3;

  final _controller = PageController();
  int _index = 0;
  bool _saving = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (_saving) return;
    setState(() => _saving = true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_storageKey, true);
    // Refresh the cached flag so the router does not send the user back to
    // onboarding after they sign in during this same app session.
    ref.invalidate(onboardingCompletedProvider);
    if (!mounted) return;
    context.go('/projects');
  }

  void _next() {
    if (_index == _slideCount - 1) {
      _finish();
      return;
    }

    _controller.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final slides = [
      _OnboardingSlide(
        icon: AppIcons.documentsFilled,
        title: l10n.onboardingOrganizeTitle,
        body: l10n.onboardingOrganizeBody,
      ),
      _OnboardingSlide(
        icon: AppIcons.askFilled,
        title: l10n.onboardingAskTitle,
        body: l10n.onboardingAskBody,
      ),
      _OnboardingSlide(
        icon: AppIcons.translateFilled,
        title: l10n.onboardingFormatsTitle,
        body: l10n.onboardingFormatsBody,
      ),
    ];
    final isLast = _index == slides.length - 1;

    return Scaffold(
      backgroundColor: context.brand.field,
      body: AnnotatedRegion(
        value: SystemUiOverlayStyle.light,
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const IconTheme(
                          data: IconThemeData(color: BrandColors.onField),
                          child: AppSettingsButton(),
                        ),
                        TextButton(
                          onPressed: _saving ? null : _finish,
                          style: TextButton.styleFrom(
                            foregroundColor: BrandColors.onField,
                          ),
                          child: Text(l10n.skip),
                        ),
                      ],
                    ),
                    Expanded(
                      child: PageView.builder(
                        controller: _controller,
                        itemCount: slides.length,
                        onPageChanged: (value) =>
                            setState(() => _index = value),
                        itemBuilder: (context, index) =>
                            _OnboardingPanel(slide: slides[index]),
                      ),
                    ),
                    Semantics(
                      label: l10n.stepOf(_index + 1, slides.length),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var i = 0; i < slides.length; i++)
                            Container(
                              width: i == _index ? 24 : 8,
                              height: 8,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: i == _index
                                    ? BrandColors.accent
                                    : BrandColors.onFieldMuted,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    AppButton(
                      label: isLast ? l10n.getStarted : l10n.next,
                      loading: _saving,
                      kind: AppButtonKind.accent,
                      onPressed: _next,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingPanel extends StatelessWidget {
  const _OnboardingPanel({required this.slide});

  final _OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            CircleAvatar(
              radius: 72,
              backgroundColor: BrandColors.accent,
              child: Icon(slide.icon, size: 64, color: BrandColors.onAccent),
            ),
            const SizedBox(height: AppSpacing.xxl),
            Text(
              slide.title,
              textAlign: TextAlign.center,
              style: context.text.displayMedium?.copyWith(
                color: BrandColors.onField,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              slide.body,
              textAlign: TextAlign.center,
              style: context.text.bodyLarge?.copyWith(
                color: BrandColors.onFieldMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;
}
