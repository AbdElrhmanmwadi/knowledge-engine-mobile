import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../localization/locale_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_icons.dart';
import '../theme/app_spacing.dart';
import '../theme/theme_controller.dart';
import 'app_button.dart';

/// Language, appearance and, when signed in, signing out.
Future<void> showAppSettings(BuildContext context, {VoidCallback? onSignOut}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _AppSettingsSheet(onSignOut: onSignOut),
    );

class _AppSettingsSheet extends ConsumerWidget {
  const _AppSettingsSheet({this.onSignOut});

  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = ref.watch(localeProvider)?.languageCode;
    final mode = ref.watch(themeModeProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            header: true,
            child: Text(l10n.settings, style: context.text.titleLarge),
          ),
          const SizedBox(height: AppSpacing.lg),
          _Choices<String>(
            label: l10n.language,
            value: locale ?? 'system',
            options: {
              'system': l10n.themeSystem,
              'ar': 'العربية',
              'en': 'English',
            },
            onChanged: (code) => ref
                .read(localeProvider.notifier)
                .setLocale(code == 'system' ? null : Locale(code)),
          ),
          const SizedBox(height: AppSpacing.lg),
          _Choices<ThemeMode>(
            label: l10n.appearance,
            value: mode,
            options: {
              ThemeMode.system: l10n.themeSystem,
              ThemeMode.light: l10n.themeLight,
              ThemeMode.dark: l10n.themeDark,
            },
            onChanged: ref.read(themeModeProvider.notifier).setTheme,
          ),
          if (onSignOut != null) ...[
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: l10n.logout,
              icon: AppIcons.signOut,
              kind: AppButtonKind.secondary,
              onPressed: () {
                Navigator.of(context).pop();
                onSignOut!();
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _Choices<T extends Object> extends StatelessWidget {
  const _Choices({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final T value;
  final Map<T, String> options;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: context.text.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        RadioGroup<T>(
          groupValue: value,
          onChanged: (next) {
            if (next != null) onChanged(next);
          },
          child: Column(
            children: [
              for (final MapEntry(:key, value: text) in options.entries)
                RadioListTile<T>(
                  value: key,
                  title: Text(text, style: context.text.bodyLarge),
                  contentPadding: EdgeInsets.zero,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Opens [showAppSettings] from an app bar.
class AppSettingsButton extends StatelessWidget {
  const AppSettingsButton({super.key, this.onSignOut});

  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: context.l10n.settings,
        icon: const Icon(AppIcons.settings),
        onPressed: () => showAppSettings(context, onSignOut: onSignOut),
      );
}
