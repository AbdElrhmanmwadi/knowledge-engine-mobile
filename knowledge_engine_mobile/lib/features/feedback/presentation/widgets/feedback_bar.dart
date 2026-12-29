import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../l10n/l10n.dart';

/// Asks whether an answer was helpful.
///
/// The parent updates [rating] as soon as [onSubmit] is called and reverts it
/// if the request fails. "Not helpful" also offers an optional comment.
class FeedbackBar extends StatefulWidget {
  const FeedbackBar({
    super.key,
    required this.rating,
    required this.isSubmitting,
    required this.onSubmit,
    this.errorMessage,
  });

  /// `1` (helpful), `-1` (not helpful) or `null` (not rated).
  final int? rating;
  final bool isSubmitting;
  final void Function(int rating, {String? comment}) onSubmit;
  final String? errorMessage;

  @override
  State<FeedbackBar> createState() => _FeedbackBarState();
}

class _FeedbackBarState extends State<FeedbackBar> {
  final _comment = TextEditingController();
  bool _showComment = false;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  void _rate(int rating) {
    widget.onSubmit(rating);
    setState(() => _showComment = rating == -1);
  }

  void _sendComment() {
    final comment = _comment.text.trim();
    widget.onSubmit(-1, comment: comment.isEmpty ? null : comment);
    setState(() => _showComment = false);
    _comment.clear();
  }

  Widget _button(int rating, IconData icon, IconData selected, String label) {
    final chosen = widget.rating == rating;
    return IconButton(
      tooltip: label,
      isSelected: chosen,
      color: context.colors.onSurfaceVariant,
      icon: Icon(icon, size: 20),
      selectedIcon: Icon(selected, size: 20, color: context.colors.primary),
      onPressed: widget.isSubmitting ? null : () => _rate(rating),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Flexible(
              child: Semantics(
                liveRegion: widget.rating != null,
                child: Text(
                  widget.rating == null
                      ? l10n.feedbackPrompt
                      : l10n.feedbackThanks,
                  style: context.text.bodySmall,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            _button(
              1,
              AppIcons.like,
              AppIcons.likeFilled,
              l10n.feedbackHelpful,
            ),
            _button(
              -1,
              AppIcons.dislike,
              AppIcons.dislikeFilled,
              l10n.feedbackNotHelpful,
            ),
          ],
        ),
        if (_showComment) ...[
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: _comment,
            enabled: !widget.isSubmitting,
            minLines: 1,
            maxLines: 3,
            textInputAction: TextInputAction.send,
            onSubmitted: (_) => _sendComment(),
            decoration: InputDecoration(
              labelText: l10n.feedbackCommentHint,
              suffixIcon: IconButton(
                tooltip: l10n.send,
                icon: const Icon(AppIcons.send),
                onPressed: widget.isSubmitting ? null : _sendComment,
              ),
            ),
          ),
        ],
        if (widget.errorMessage case final error?)
          Text(
            error,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.error,
            ),
          ),
      ],
    );
  }
}
