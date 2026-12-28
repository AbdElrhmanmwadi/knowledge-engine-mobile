import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';

/// Number field for "how many", with its allowed range.
class LimitField extends StatelessWidget {
  const LimitField({
    super.key,
    required this.label,
    required this.initialValue,
    required this.min,
    required this.max,
    required this.enabled,
    required this.onChanged,
    this.error,
  });

  final String label;
  final int initialValue;
  final int min;
  final int max;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final String? error;

  @override
  Widget build(BuildContext context) => TextFormField(
        initialValue: '$initialValue',
        enabled: enabled,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          helperText: context.l10n.rangeLimit(min, max),
          errorText:
              error == null ? null : localizeMessage(context.l10n, error!),
        ),
      );
}
