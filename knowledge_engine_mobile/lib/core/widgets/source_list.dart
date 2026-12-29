import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../models/project_file.dart';
import '../theme/app_colors.dart';
import '../theme/app_icons.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import 'answer_text.dart';
import 'section_card.dart';

/// Where a passage comes from ("report.pdf · page 3"), or null when the
/// backend sent nothing a reader could use.
String? passageOrigin(AppLocalizations l10n, Map<String, dynamic>? metadata) {
  final source = metadata?['source'];
  final page = metadata?['page_label'];
  final parts = [
    if (source is String && source.trim().isNotEmpty)
      ProjectFile.displayNameOf(source.split(RegExp(r'[/\\]')).last),
    if (page != null && '$page'.trim().isNotEmpty) l10n.pageNumber('$page'),
  ];
  return parts.isEmpty ? null : parts.join(' · ');
}

/// The passages an answer was based on, collapsed under their count.
class SourceList extends StatelessWidget {
  const SourceList({super.key, required this.passages});

  final List<({String text, String? origin})> passages;

  @override
  Widget build(BuildContext context) {
    return MoreOptions(
      title: context.l10n.sourceCount(passages.length),
      icon: AppIcons.sources,
      children: [
        for (final passage in passages)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: PassageBox(text: passage.text, origin: passage.origin),
          ),
      ],
    );
  }
}

/// A quoted passage. Long ones are cut until tapped.
class PassageBox extends StatefulWidget {
  const PassageBox({super.key, required this.text, this.origin});

  final String text;
  final String? origin;

  @override
  State<PassageBox> createState() => _PassageBoxState();
}

class _PassageBoxState extends State<PassageBox> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final text = widget.text.trim();
    final long = text.length > 220 || '\n'.allMatches(text).length > 3;
    final origin = widget.origin;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: AppRadius.control,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (origin != null) ...[
            Text(origin, style: context.text.labelMedium),
            const SizedBox(height: AppSpacing.xs),
          ],
          Text(
            text,
            maxLines: _open || !long ? null : 4,
            overflow: _open || !long ? null : TextOverflow.ellipsis,
            textDirection: contentDirection(text),
            style: context.text.bodyMedium,
          ),
          if (long)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                onPressed: () => setState(() => _open = !_open),
                child: Text(
                  _open ? context.l10n.showLess : context.l10n.showMore,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
