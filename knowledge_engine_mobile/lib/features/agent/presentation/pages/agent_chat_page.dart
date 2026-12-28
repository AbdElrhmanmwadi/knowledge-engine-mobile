import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/brand_colors.dart';
import '../../../../core/widgets/answer_text.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/project_page.dart';
import '../../../../core/widgets/source_list.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../../../feedback/presentation/widgets/feedback_bar.dart';
import '../../../projects/presentation/providers/recent_projects_provider.dart';
import '../../../voice/presentation/widgets/voice_input_button.dart';
import '../providers/agent_notifier.dart';
import '../providers/agent_provider.dart';
import '../widgets/chat_history_sheet.dart';

/// Conversation about the project's documents, with history.
class AgentChatPage extends ConsumerStatefulWidget {
  const AgentChatPage({
    super.key,
    required this.projectId,
    this.onAddDocuments,
  });

  final int projectId;

  /// Leads to the documents while the project has none.
  final VoidCallback? onAddDocuments;

  @override
  ConsumerState<AgentChatPage> createState() => _AgentChatPageState();
}

class _AgentChatPageState extends ConsumerState<AgentChatPage> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  AgentNotifier get _notifier =>
      ref.read(agentNotifierProvider(widget.projectId).notifier);

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _send() async {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;
    _notifier.updateInput(text);
    _inputController.clear();
    await _notifier.sendMessage();
    _scrollToBottom();
  }

  void _startNewChat() {
    _notifier.cancelStreaming();
    _notifier.startNewConversation();
    _inputController.clear();
  }

  Future<void> _openHistory() async {
    // Otherwise the keyboard comes back when the sheet closes.
    FocusManager.instance.primaryFocus?.unfocus();
    // The sheet rebuilds by itself when the conversations finish loading.
    unawaited(_notifier.loadSessions());
    final sessionId = await showChatHistory(context, widget.projectId);
    if (sessionId == null || !mounted) return;
    await _notifier.openSession(sessionId);
    _scrollToBottom();
  }

  void _onState(AgentState? previous, AgentState next) {
    final last = next.messages.lastOrNull?.content;
    if (next.messages.length != (previous?.messages.length ?? 0) ||
        last != previous?.messages.lastOrNull?.content) {
      _scrollToBottom();
    }
    // A question that got no answer comes back, unless a new one was typed.
    if ((previous?.isSending ?? false) &&
        !next.isSending &&
        next.input.isNotEmpty &&
        _inputController.text.isEmpty) {
      _setInput(next.input);
    }
  }

  void _setInput(String text) {
    _inputController.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = ref.watch(agentStateProvider(widget.projectId));
    ref.listen(agentStateProvider(widget.projectId), _onState);

    return ProjectPage(
      projectId: widget.projectId,
      title: l10n.navChat,
      actions: [
        IconButton(
          tooltip: l10n.agentHistory,
          icon: const Icon(Icons.history_rounded),
          onPressed: _openHistory,
        ),
        IconButton(
          tooltip: l10n.agentNewChat,
          icon: const Icon(Icons.add_comment_outlined),
          disabledColor: BrandColors.onFieldMuted.withValues(alpha: 0.5),
          onPressed: state.hasMessages ? _startNewChat : null,
        ),
        const SizedBox(width: AppSpacing.xs),
      ],
      bottomBar: _InputBar(
        controller: _inputController,
        isSending: state.isSending,
        onSend: _send,
        onStop: _notifier.cancelStreaming,
        onVoiceText: _setInput,
      ),
      body: Column(
        children: [
          Expanded(
            child: state.hasMessages
                ? _MessageList(
                    state: state,
                    controller: _scrollController,
                    projectId: widget.projectId,
                  )
                : _EmptyChat(
                    projectId: widget.projectId,
                    onAddDocuments: widget.onAddDocuments,
                  ),
          ),
          if (state.errorMessage case final error?)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: AppBanner.error(localizeMessage(l10n, error)),
            ),
        ],
      ),
    );
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({
    required this.state,
    required this.controller,
    required this.projectId,
  });

  final AgentState state;
  final ScrollController controller;
  final int projectId;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final side = ((constraints.maxWidth - AppSpacing.pageWidth) / 2).clamp(
          AppSpacing.lg,
          double.infinity,
        );
        return ListView.builder(
          controller: controller,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.symmetric(
            horizontal: side,
            vertical: AppSpacing.lg,
          ),
          itemCount: state.messages.length,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            child: _Message(
              message: state.messages[index],
              index: index,
              projectId: projectId,
              maxWidth: (constraints.maxWidth - 2 * side) * 0.85,
            ),
          ),
        );
      },
    );
  }
}

class _Message extends ConsumerWidget {
  const _Message({
    required this.message,
    required this.index,
    required this.projectId,
    required this.maxWidth,
  });

  final ChatMessage message;
  final int index;
  final int projectId;
  final double maxWidth;

  static const _corner = Radius.circular(AppRadius.lg);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final content = message.content;

    if (message.isUser) {
      return Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Semantics(
          label: l10n.a11yYouMessage(content),
          excludeSemantics: true,
          child: Container(
            constraints: BoxConstraints(maxWidth: maxWidth),
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: context.brand.bubble,
              borderRadius: const BorderRadiusDirectional.only(
                topStart: _corner,
                topEnd: _corner,
                bottomStart: _corner,
                bottomEnd: Radius.circular(6),
              ),
            ),
            child: Text(
              content,
              textDirection: contentDirection(content),
              style: context.text.bodyLarge?.copyWith(
                color: BrandColors.onField,
              ),
            ),
          ),
        ),
      );
    }

    // No text has arrived yet.
    if (message.isStreaming && content.isEmpty) {
      return Semantics(
        liveRegion: true,
        child: Row(
          children: [
            const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: AppSpacing.md),
            Text(
              l10n.thinking,
              style: context.text.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    final finished =
        !message.isError && !message.isStreaming && content.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
          decoration: BoxDecoration(
            color: colors.surfaceContainer,
            borderRadius: const BorderRadiusDirectional.only(
              topStart: _corner,
              topEnd: _corner,
              bottomStart: Radius.circular(6),
              bottomEnd: _corner,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                // One unit for screen readers, updated while the answer arrives.
                label: l10n.a11yAssistantMessage(content),
                liveRegion: message.isStreaming,
                child: ExcludeSemantics(
                  child: SelectableText.rich(
                    answerSpan(
                      content,
                      context.text.bodyLarge!.copyWith(
                        color: message.isError
                            ? colors.error
                            : colors.onSurface,
                      ),
                    ),
                    textDirection: contentDirection(content),
                  ),
                ),
              ),
              if (message.sources.isNotEmpty)
                SourceList(
                  passages: [
                    for (final source in message.sources)
                      (
                        text: source.text,
                        origin: passageOrigin(l10n, source.metadata),
                      ),
                  ],
                ),
            ],
          ),
        ),
        if (finished)
          FeedbackBar(
            rating: message.rating,
            isSubmitting: message.isSubmittingFeedback,
            onSubmit: (rating, {String? comment}) => ref
                .read(agentNotifierProvider(projectId).notifier)
                .submitFeedback(index, rating, comment: comment),
          ),
      ],
    );
  }
}

class _EmptyChat extends ConsumerWidget {
  const _EmptyChat({required this.projectId, this.onAddDocuments});

  final int projectId;
  final VoidCallback? onAddDocuments;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final files = ref.watch(projectFilesProvider(projectId)).asData?.value;
    final noDocuments =
        files != null && files.isEmpty && onAddDocuments != null;
    return Center(
      child: SingleChildScrollView(
        child: noDocuments
            ? EmptyState(
                icon: Icons.note_add_outlined,
                title: l10n.chatNeedsDocuments,
                message: l10n.chatNeedsDocumentsBody,
                action: AppButton(
                  label: l10n.addDocument,
                  icon: Icons.add_rounded,
                  onPressed: onAddDocuments,
                ),
              )
            : EmptyState(
                icon: Icons.chat_bubble_outline_rounded,
                title: l10n.agentEmptyTitle,
                message: l10n.agentEmptyBody,
              ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({
    required this.controller,
    required this.isSending,
    required this.onSend,
    required this.onStop,
    required this.onVoiceText,
  });

  final TextEditingController controller;
  final bool isSending;
  final VoidCallback onSend;
  final VoidCallback onStop;
  final ValueChanged<String> onVoiceText;

  static OutlineInputBorder _pill(Color color) => OutlineInputBorder(
    borderRadius: const BorderRadius.all(Radius.circular(28)),
    borderSide: BorderSide(color: color, width: 2),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppSpacing.pageWidth + 2 * AppSpacing.lg,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  minLines: 1,
                  maxLines: 5,
                  textInputAction: TextInputAction.send,
                  onSubmitted: isSending ? null : (_) => onSend(),
                  decoration: InputDecoration(
                    fillColor: context.colors.surfaceContainer,
                    enabledBorder: _pill(Colors.transparent),
                    focusedBorder: _pill(context.colors.primary),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    hintText: l10n.agentInputHint,
                    suffixIcon: VoiceInputButton(
                      enabled: !isSending,
                      onTranscribed: onVoiceText,
                      onError: (message) => showToast(context, message),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              ValueListenableBuilder(
                valueListenable: controller,
                builder: (context, value, _) => IconButton.filled(
                  tooltip: isSending ? l10n.stop : l10n.send,
                  style: IconButton.styleFrom(
                    minimumSize: const Size.square(56),
                  ),
                  onPressed: isSending
                      ? onStop
                      : value.text.trim().isEmpty
                      ? null
                      : onSend,
                  icon: Icon(
                    isSending ? Icons.stop_rounded : Icons.arrow_upward_rounded,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
