import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_settings_sheet.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../../data/models/auth_failure.dart';

/// Frame of all signed-out pages: app name, what the page is for, and its form.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
    this.footer,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        shape: const Border(),
        automaticallyImplyLeading: navigator.canPop(),
        actions: const [
          AppSettingsButton(),
          SizedBox(width: AppSpacing.xs),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              0,
              AppSpacing.xl,
              AppSpacing.xl,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.l10n.appTitle,
                    style: context.text.titleSmall?.copyWith(
                      color: context.colors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Semantics(
                    header: true,
                    child: Text(title, style: context.text.headlineMedium),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    subtitle,
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  AutofillGroup(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: children,
                    ),
                  ),
                  if (footer != null) ...[
                    const SizedBox(height: AppSpacing.lg),
                    Center(child: footer),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Text field styled consistently with the rest of the app.
///
/// When [obscureText] is true a show/hide toggle is added automatically so
/// users can verify what they typed. Pass [autofillHints] to let the OS /
/// password manager offer saved credentials.
class AuthTextField extends StatefulWidget {
  const AuthTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.icon,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.errorText,
    this.onSubmitted,
    this.enabled = true,
    this.autofillHints,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? icon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? errorText;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final Iterable<String>? autofillHints;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  late bool _obscured = widget.obscureText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: _obscured,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      onSubmitted: widget.onSubmitted,
      enabled: widget.enabled,
      autocorrect: false,
      autofillHints: widget.autofillHints,
      style: context.text.bodyLarge,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        errorText: widget.errorText,
        errorMaxLines: 3,
        prefixIcon: widget.icon != null
            ? Icon(widget.icon, size: 20)
            : null,
        suffixIcon: widget.obscureText
            ? IconButton(
                tooltip: _obscured
                    ? context.l10n.showPassword
                    : context.l10n.hidePassword,
                icon: Icon(
                  _obscured
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                onPressed: widget.enabled
                    ? () => setState(() => _obscured = !_obscured)
                    : null,
              )
            : null,
      ),
    );
  }
}

/// Primary filled submit button with loading state.
class AuthSubmitButton extends StatelessWidget {
  const AuthSubmitButton({
    super.key,
    required this.label,
    required this.loadingLabel,
    required this.isLoading,
    required this.onPressed,
    this.enabled = true,
  });

  final String label;
  final String loadingLabel;
  final bool isLoading;
  final VoidCallback onPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) => AppButton(
        label: isLoading ? loadingLabel : label,
        loading: isLoading,
        expand: true,
        onPressed: enabled ? onPressed : null,
      );
}

/// Maps an [AuthFailure] (or any error) to a localized, user-friendly
/// message following the backend error contract.
String describeAuthFailure(
  BuildContext context,
  Object error, {
  bool isLogin = false,
  bool isPasswordReset = false,
}) {
  final l10n = context.l10n;

  if (error is! AuthFailure) {
    return l10n.authErrorGeneric;
  }

  if (isLogin) {
    if (error.statusCode == 401) return l10n.authErrorInvalidCredentials;
    if (error.isGoogleOnlyAccount) return l10n.authErrorGoogleAccount;
    if (error.statusCode == 403) return l10n.authErrorEmailNotVerified;
  }

  if (isPasswordReset) {
    if (error.statusCode == 401) {
      return error.message.toLowerCase().contains('expired')
          ? l10n.authErrorResetLinkExpired
          : l10n.authErrorResetLinkInvalid;
    }
    if (error.statusCode == 422) return l10n.authPasswordRule;
  }

  if (error.isNetworkError) return l10n.authErrorNetwork;

  return localizeMessage(l10n, error.message);
}
