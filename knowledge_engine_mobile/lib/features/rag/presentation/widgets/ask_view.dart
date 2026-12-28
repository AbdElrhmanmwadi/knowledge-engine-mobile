import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/answer_text.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../core/widgets/source_list.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../../../feedback/presentation/widgets/feedback_bar.dart';
import '../../../voice/presentation/widgets/voice_input_button.dart';
import '../providers/rag_notifier.dart';
import '../providers/rag_provider.dart';
import 'limit_field.dart';

/// One question, one answer, no conversation.
class AskView extends ConsumerStatefulWidget {
  const AskView({super.key, required this.projectId});
  final int projectId;

  @override
  ConsumerState<AskView> createState() => _AskViewState();
}

class _AskViewState extends ConsumerState<AskView> {
  final _question = TextEditingController();

  @override
  void dispose() {
    _question.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = ref.watch(ragStateProvider(widget.projectId));
    final notifier = ref.read(ragNotifierProvider(widget.projectId).notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          title: l10n.askAi,
          subtitle: l10n.askAiHint,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _question,
                enabled: !state.isAnswering,
                minLines: 2,
                maxLines: 6,
                onChanged: notifier.updateQuestion,
                decoration: InputDecoration(
                  labelText: l10n.yourQuestion,
                  alignLabelWithHint: true,
                  suffixIcon: VoiceInputButton(
                    enabled: !state.isBusy,
                    onTranscribed: (text) {
                      _question.value = TextEditingValue(
                        text: text,
                        selection: TextSelection.collapsed(offset: text.length),
                      );
                      notifier.updateQuestion(text);
                    },
                    onError: (message) => showToast(context, message),
                  ),
                ),
              ),
              MoreOptions(
                title: l10n.options,
                children: [
                  LimitField(
                    label: l10n.sourcesToUse,
                    initialValue: state.answerLimit,
                    min: ValidationConstants.minRagLimit,
                    max: ValidationConstants.maxRagLimit,
                    enabled: !state.isBusy,
                    error: state.answerLimitError,
                    onChanged: notifier.updateAnswerLimit,
                  ),
                ],
              ),
              if (state.answerErrorMessage case final error?) ...[
                AppBanner.error(localizeMessage(l10n, error)),
                const SizedBox(height: AppSpacing.md),
              ],
              // While the answer arrives the button stops it.
              if (state.isAnswering)
                AppButton(
                  label: l10n.stop,
                  icon: AppIcons.stop,
                  kind: AppButtonKind.secondary,
                  onPressed: notifier.cancelAnswer,
                )
              else
                AppButton(
                  label: l10n.ask,
                  onPressed: state.canAsk
                      ? () {
                          FocusScope.of(context).unfocus();
                          notifier.askQuestion();
                        }
                      : null,
                ),
            ],
          ),
        ),
        if (state.isAnswering || state.answerResponse != null) ...[
          const SizedBox(height: AppSpacing.lg),
          _Answer(state: state, notifier: notifier),
        ],
      ],
    );
  }
}

class _Answer extends StatelessWidget {
  const _Answer({required this.state, required this.notifier});

  final RagState state;
  final RagNotifier notifier;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final response = state.answerResponse;
    final answer = response?.answer ?? '';
    final finished = !state.isAnswering && answer.trim().isNotEmpty;

    return SectionCard(
      title: l10n.answerLabel,
      trailing: state.isAnswering
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : finished
              ? IconButton(
                  tooltip: l10n.copy,
                  icon: const Icon(AppIcons.copy, size: 20),
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: answer));
                    if (context.mounted) showToast(context, l10n.copied);
                  },
                )
              : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (answer.isEmpty)
            Text(
              state.isAnswering ? l10n.thinking : l10n.noAnswer,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            )
          else
            Semantics(
              // One unit for screen readers, updated while it arrives.
              label: l10n.a11yAnswer(answer),
              liveRegion: state.isAnswering,
              child: ExcludeSemantics(
                child: SelectableText.rich(
                  answerSpan(answer, context.text.bodyLarge!),
                  textDirection: contentDirection(answer),
                ),
              ),
            ),
          if (finished) ...[
            const SizedBox(height: AppSpacing.sm),
            FeedbackBar(
              rating: state.feedbackRating,
              isSubmitting: state.isSubmittingFeedback,
              errorMessage: state.feedbackError == null
                  ? null
                  : localizeMessage(l10n, state.feedbackError!),
              onSubmit: notifier.submitAnswerFeedback,
            ),
            if (state.hasDebugData) _TechnicalDetails(state: state),
          ],
        ],
      ),
    );
  }
}

/// What was sent to the model, for whoever is checking why it answered so.
class _TechnicalDetails extends StatelessWidget {
  const _TechnicalDetails({required this.state});

  final RagState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final response = state.answerResponse!;
    final prompt = response.fullPrompt?.trim() ?? '';
    final history = response.chatHistory ?? const [];
    final text = [
      if (prompt.isNotEmpty) prompt,
      for (final item in history) '${item['role']}: ${item['content'] ?? ''}',
    ].join('\n\n');

    return MoreOptions(
      title: l10n.technicalDetails,
      icon: AppIcons.technical,
      children: [
        if (response.retrievedChunks case final count?)
          Text(l10n.sourceCount(count), style: context.text.bodySmall),
        const SizedBox(height: AppSpacing.sm),
        PassageBox(text: text, origin: l10n.sentToModel),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppButton(
            label: l10n.copy,
            icon: AppIcons.copy,
            kind: AppButtonKind.text,
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: text));
              if (context.mounted) showToast(context, l10n.copied);
            },
          ),
        ),
      ],
    );
  }
}
