import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';

/// Messages that notifiers and the network layer produce in English, without a
/// context to translate them in. State keeps the English text and the widgets
/// translate it with [localizeMessage] when they show it.
final List<String Function(AppLocalizations)> translatableMessages = [
  (l) => l.msgServerReturnedEmptyAudioResponse,
  (l) => l.msgSegmentOverlapSmallerThanSegment,
  (l) => l.msgFileCannotReadOnDevice,
  (l) => l.msgFileTypeSupported,
  (l) => l.msgFileListCouldOpened,
  (l) => l.msgChooseFileBeforeUploading,
  (l) => l.msgUploadFailed,
  (l) => l.msgUploadFileFirst,
  (l) => l.msgPreparingDocument,
  (l) => l.msgDocumentCouldPrepared,
  (l) => l.msgPrepareDocumentFirst,
  (l) => l.msgUpdatingKnowledgeBase,
  (l) => l.msgDocumentReady,
  (l) => l.msgCouldntUpdateKnowledgeBase,
  (l) => l.msgSegmentSizeNumber,
  (l) => l.msgSegmentOverlapNumber,
  (l) => l.msgCorrectSegmentSettings,
  (l) => l.msgEnterProjectNumber,
  (l) => l.msgProjectNumber1More,
  (l) => l.msgCouldntCreateProject,
  (l) => l.msgCouldntSaveProjectRecents,
  (l) => l.msgCouldntDeleteProject,
  (l) => l.msgSomethingWentWrong,
  (l) => l.msgCouldntReachServerCheckYour,
  (l) => l.msgRequestTookTooLong,
  (l) => l.msgReceivedUnexpectedResponse,
  (l) => l.msgRequestLooksInvalidCheck,
  (l) => l.msgDontHavePermission,
  (l) => l.msgCouldntFindWhatRequested,
  (l) => l.msgServerErrorMoment,
  (l) => l.msgAiLimit,
  (l) => l.msgAiDown,
  (l) => l.msgNoTextInFile,
  (l) => l.msgAnswerCutOff,
  (l) => l.msgMicrophoneAccessOffEnableSystem,
  (l) => l.msgRecordingAvailableOnDevice,
  (l) => l.msgCouldStartRecording,
  (l) => l.msgCouldStopRecording,
  (l) => l.msgNoRecordingCaptured,
  (l) => l.msgAudioFileMissingRecord,
  (l) => l.msgNoSpeechDetected,
  (l) => l.msgRecordAudioPickFileFirst,
  (l) => l.msgAudioFileMissingRecordPick,
  (l) => l.msgEnterTextSpeak,
  (l) => l.msgVoiceChatFailed,
  (l) => l.msgThereNoAudioPlayYet,
  (l) => l.msgLastAnswerCameWithoutAudio,
  (l) => l.msgPlaybackFailed,
  (l) => l.msgCouldntSubmitFeedback,
  (l) => l.msgQuestionCouldAnswered,
  (l) => l.msgCouldntLoadConversations,
  (l) => l.msgCouldntOpenConversation,
  (l) => l.msgCouldntDeleteConversation,
  (l) => l.msgChooseFileFirst,
  (l) => l.msgChooseTwoDifferentLanguages,
  (l) => l.msgTranslationCouldStarted,
  (l) => l.msgEnterTranslationNumber,
  (l) => l.msgCouldntRefreshStatus,
  (l) => l.msgStartTranslationFirst,
  (l) => l.msgTranslationFinishedYet,
  (l) => l.msgTranslationNumberValid,
  (l) => l.msgCouldntDownloadFile,
  (l) => l.msgEnterSomethingSearch,
  (l) => l.msgCouldntSearchRightNow,
  (l) => l.msgEnterQuestionFirst,
  (l) => l.msgCouldntGenerateAnswer,
  (l) => l.msgHaveAccessProject,
  (l) => l.msgProjectFound,
  (l) => l.msgTooManyAttemptsLater,
  (l) => l.msgTranslationJobFound,
  (l) => l.msgAgentSessionFound,
  (l) => l.msgSpeechToTextFailed,
  (l) => l.msgTextToSpeechFailed,
];

typedef _Pattern = (
  RegExp,
  String Function(AppLocalizations l10n, RegExpMatch match),
);

final List<_Pattern> _patterns = [
  (
    RegExp(r'^Segment size must be between (\d+) and (\d+)\.$'),
    (l, m) => l.msgSegmentSizeRange(m[1]!, m[2]!),
  ),
  (
    RegExp(r'^Segment overlap must be between (\d+) and (\d+)\.$'),
    (l, m) => l.msgSegmentOverlapRange(m[1]!, m[2]!),
  ),
  (
    RegExp(r'^The number must be between (\d+) and (\d+)\.$'),
    (l, m) => l.msgNumberRange(m[1]!, m[2]!),
  ),
  (RegExp(r'^Selected (.+)$'), (l, m) => l.msgSelected(m[1]!)),
  (RegExp(r'^Uploading (.+)$'), (l, m) => l.msgUploading(m[1]!)),
  (RegExp(r'^Uploaded (.+)$'), (l, m) => l.msgUploaded(m[1]!)),
  (
    RegExp(r'^Document prepared: (\d+) sections$'),
    (l, m) => l.msgPrepared(m[1]!),
  ),
];

/// English text of every translatable message, so that no text is kept twice.
final Map<String, String Function(AppLocalizations)> _byEnglish = () {
  final english = lookupAppLocalizations(const Locale('en'));
  return {for (final message in translatableMessages) message(english): message};
}();

/// Translates [raw] when it is a message the app knows. Anything else, such as
/// a reason written by the server, is returned as it came.
String localizeMessage(AppLocalizations l10n, String raw) {
  final text = raw.trim();
  final known = _byEnglish[text];
  if (known != null) return known(l10n);
  for (final (pattern, build) in _patterns) {
    final match = pattern.firstMatch(text);
    if (match != null) return build(l10n, match);
  }
  return raw;
}
