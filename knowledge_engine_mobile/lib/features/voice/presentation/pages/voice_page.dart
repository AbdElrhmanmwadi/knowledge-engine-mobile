import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/config/constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/brand_colors.dart';
import '../../../../core/widgets/answer_text.dart';
import '../../../../core/widgets/app_banner.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dialogs.dart';
import '../../../../core/widgets/project_page.dart';
import '../../../../core/widgets/section_card.dart';
import '../../../../l10n/l10n.dart';
import '../../../../l10n/messages.dart';
import '../../../rag/presentation/widgets/limit_field.dart';
import '../providers/voice_provider.dart';

/// Ask with a recording, turn a recording into text, or have text read aloud.
class VoicePage extends ConsumerStatefulWidget {
  const VoicePage({super.key, required this.projectId, this.visible = true});

  final int projectId;

  /// False while another section of the project is on screen.
  final bool visible;

  @override
  ConsumerState<VoicePage> createState() => _VoicePageState();
}

class _VoicePageState extends ConsumerState<VoicePage> {
  final _speech = TextEditingController();

  VoiceNotifier get _notifier =>
      ref.read(voiceNotifierProvider(widget.projectId).notifier);

  @override
  void didUpdateWidget(VoicePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Never keep the microphone or the speaker on behind another section.
    if (oldWidget.visible && !widget.visible) {
      final state = ref.read(voiceStateProvider(widget.projectId));
      if (state.isRecording) Future.microtask(_notifier.stopRecording);
      if (state.isPlayingAudio) Future.microtask(_notifier.stopPlayback);
    }
  }

  @override
  void dispose() {
    _speech.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = ref.watch(voiceStateProvider(widget.projectId));
    // The transcript or the answer becomes the text to read aloud.
    ref.listen(voiceStateProvider(widget.projectId).select((s) => s.ttsText), (
      _,
      text,
    ) {
      if (text != _speech.text) _speech.text = text;
    });

    return ProjectPage(
      projectId: widget.projectId,
      title: l10n.navVoice,
      body: PageContent(
        children: [
          if (state.micPermissionDenied)
            AppBanner(
              tone: BannerTone.warning,
              message: l10n.micAccessOff,
              actionLabel: l10n.openSettings,
              onAction: openAppSettings,
            ),
          if (state.actionError case final error?)
            AppBanner.error(localizeMessage(l10n, error)),
          _RecordingCard(state: state, notifier: _notifier),
          if (state.transcript.isNotEmpty || state.answer.isNotEmpty)
            _ResultCard(state: state, notifier: _notifier),
          _ReadAloudCard(
            state: state,
            notifier: _notifier,
            controller: _speech,
          ),
        ],
      ),
    );
  }
}

class _RecordingCard extends StatelessWidget {
  const _RecordingCard({required this.state, required this.notifier});

  final VoiceState state;
  final VoiceNotifier notifier;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final recording = state.isRecording;
    final ready = state.hasAudioFile && !recording;

    return SectionCard(
      title: l10n.askByVoice,
      subtitle: l10n.askByVoiceHint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton.filled(
                tooltip: recording ? l10n.stop : l10n.tapToRecord,
                iconSize: 34,
                style: IconButton.styleFrom(
                  minimumSize: const Size.square(80),
                  backgroundColor: recording
                      ? colors.error
                      : BrandColors.accent,
                  foregroundColor: recording
                      ? colors.onError
                      : BrandColors.onAccent,
                ),
                icon: Icon(recording ? Icons.stop_rounded : Icons.mic_rounded),
                onPressed: state.isBusy
                    ? null
                    : () {
                        HapticFeedback.mediumImpact();
                        if (recording) {
                          notifier.stopRecording();
                        } else {
                          notifier.startRecording();
                        }
                      },
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recording ? l10n.recording : l10n.tapToRecord,
                        style: context.text.titleMedium,
                      ),
                      if (recording)
                        Text(
                          l10n.pressStopWhenDone,
                          style: context.text.bodySmall,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (ready)
            Container(
              padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: AppRadius.control,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_outline_rounded,
                    size: 20,
                    color: context.status.success,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      p.basename(state.selectedAudioPath!).startsWith('voice_')
                          ? l10n.recordingReady
                          : p.basename(state.selectedAudioPath!),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton(
                    onPressed: state.isBusy ? null : notifier.pickAudioFile,
                    child: Text(l10n.pickAudioFile),
                  ),
                ],
              ),
            )
          else
            AppButton(
              label: l10n.pickAudioFile,
              icon: Icons.audio_file_outlined,
              kind: AppButtonKind.secondary,
              onPressed: state.isBusy || recording
                  ? null
                  : notifier.pickAudioFile,
            ),
          MoreOptions(
            title: l10n.options,
            children: [
              TextFormField(
                initialValue: state.language,
                enabled: !state.isBusy,
                autocorrect: false,
                onChanged: notifier.updateLanguage,
                decoration: InputDecoration(
                  labelText: l10n.spokenLanguage,
                  helperText: l10n.spokenLanguageHint,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              LimitField(
                label: l10n.sourcesToUse,
                initialValue: state.voiceChatLimit,
                min: ValidationConstants.minVoiceChatLimit,
                max: ValidationConstants.maxVoiceChatLimit,
                enabled: !state.isBusy,
                error: state.voiceChatLimitError,
                onChanged: notifier.updateVoiceChatLimit,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: state.isVoiceChatLoading
                ? l10n.thinking
                : l10n.getVoiceAnswer,
            loading: state.isVoiceChatLoading,
            onPressed: ready && !state.isBusy ? notifier.runVoiceChat : null,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: state.isSttLoading ? l10n.transcribing : l10n.speechToText,
            loading: state.isSttLoading,
            kind: AppButtonKind.secondary,
            onPressed: ready && !state.isBusy ? notifier.runSpeechToText : null,
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.state, required this.notifier});

  final VoiceState state;
  final VoiceNotifier notifier;

  Widget _block(BuildContext context, String label, String text) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        children: [
          Expanded(child: Text(label, style: context.text.titleSmall)),
          IconButton(
            tooltip: context.l10n.copy,
            icon: const Icon(Icons.copy_rounded, size: 20),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: text));
              if (context.mounted) showToast(context, context.l10n.copied);
            },
          ),
        ],
      ),
      SelectableText.rich(
        answerSpan(text, context.text.bodyLarge!),
        textDirection: contentDirection(text),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasReply =
        state.voiceChatResponse?.audioBase64?.trim().isNotEmpty ?? false;
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (state.transcript.isNotEmpty)
            _block(context, l10n.transcript, state.transcript),
          if (state.answer.isNotEmpty) ...[
            if (state.transcript.isNotEmpty)
              const Divider(height: AppSpacing.xl),
            _block(context, l10n.answerLabel, state.answer),
            if (hasReply) ...[
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: state.isPlayingAudio ? l10n.stop : l10n.listenToAnswer,
                icon: state.isPlayingAudio
                    ? Icons.stop_rounded
                    : Icons.volume_up_outlined,
                kind: AppButtonKind.secondary,
                onPressed: state.isPlayingAudio
                    ? notifier.stopPlayback
                    : state.isBusy
                    ? null
                    : notifier.playVoiceChatReplyOnly,
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _ReadAloudCard extends StatelessWidget {
  const _ReadAloudCard({
    required this.state,
    required this.notifier,
    required this.controller,
  });

  final VoiceState state;
  final VoiceNotifier notifier;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasAudio = state.lastTtsWavBytes?.isNotEmpty ?? false;
    return SectionCard(
      title: l10n.textToSpeech,
      subtitle: l10n.textToSpeechHint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: controller,
            enabled: !state.isTtsLoading,
            minLines: 2,
            maxLines: 6,
            onChanged: notifier.updateTtsText,
            decoration: InputDecoration(
              labelText: l10n.textToRead,
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: state.isTtsLoading ? l10n.creatingAudio : l10n.synthesize,
            loading: state.isTtsLoading,
            kind: AppButtonKind.secondary,
            onPressed: state.isBusy || state.ttsText.trim().isEmpty
                ? null
                : notifier.runTextToSpeech,
          ),
          if (hasAudio) ...[
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: state.isPlayingAudio ? l10n.stop : l10n.play,
              icon: state.isPlayingAudio
                  ? Icons.stop_rounded
                  : Icons.play_arrow_rounded,
              onPressed: state.isPlayingAudio
                  ? notifier.stopPlayback
                  : state.isBusy
                  ? null
                  : notifier.playLastTtsOrVoiceReply,
            ),
          ],
        ],
      ),
    );
  }
}
