// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Voxora';

  @override
  String get error => 'Error';

  @override
  String get goToProjects => 'Go to projects';

  @override
  String routeNotFound(Object location) {
    return 'Route not found: $location';
  }

  @override
  String get language => 'Language';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get started';

  @override
  String get onboardingOrganizeTitle => 'Organize knowledge';

  @override
  String get onboardingOrganizeBody =>
      'Create project spaces for documents, questions, translations, and voice notes.';

  @override
  String get onboardingAskTitle => 'Ask with context';

  @override
  String get onboardingAskBody =>
      'Upload files, index them, and get answers grounded in your own material.';

  @override
  String get onboardingFormatsTitle => 'Work across formats';

  @override
  String get onboardingFormatsBody =>
      'Move between search, translation, and audio workflows from one focused workspace.';

  @override
  String get openProject => 'Open project';

  @override
  String get yourProjects => 'Your projects';

  @override
  String get noProjectsYet => 'No projects yet.';

  @override
  String get couldNotLoadProjects => 'Couldn’t load your projects.';

  @override
  String get retry => 'Retry';

  @override
  String get projectId => 'Project number';

  @override
  String get projectIdHint => 'e.g. 42';

  @override
  String get clear => 'Clear';

  @override
  String couldNotDeleteProject(int id) {
    return 'Couldn\'t delete Project $id.';
  }

  @override
  String projectNumber(Object id) {
    return 'Project $id';
  }

  @override
  String deleteProjectConfirmTitle(Object id) {
    return 'Delete Project $id?';
  }

  @override
  String get deleteProjectConfirmBody =>
      'Its files, index and answers will be permanently deleted.';

  @override
  String get delete => 'Delete';

  @override
  String get documents => 'Documents';

  @override
  String get stepUpload => 'Upload';

  @override
  String get stepPrepare => 'Read and split the text';

  @override
  String get stepIndex => 'Make it searchable';

  @override
  String get chooseFile => 'Choose a file';

  @override
  String get selectFileToTranslate => 'Select a file to translate';

  @override
  String get noFilesInProject => 'No files in this project yet.';

  @override
  String get couldNotLoadFiles => 'Couldn’t load this project’s files.';

  @override
  String get synthesize => 'Create audio';

  @override
  String get pickAudioFile => 'Choose an audio file';

  @override
  String get copy => 'Copy';

  @override
  String secondsWithCount(Object s) {
    return '$s seconds';
  }

  @override
  String get askPageTitle => 'Ask & Search';

  @override
  String get micAccessOff =>
      'Microphone access is off. Enable it in system settings.';

  @override
  String get settings => 'Settings';

  @override
  String get speechToText => 'Turn it into text';

  @override
  String get textToSpeech => 'Read text aloud';

  @override
  String get transcript => 'Transcript';

  @override
  String get answerLabel => 'Answer';

  @override
  String get done => 'Done';

  @override
  String get recording => 'Recording…';

  @override
  String get tapToRecord => 'Tap to record';

  @override
  String get pressStopWhenDone => 'Press stop when done';

  @override
  String get stop => 'Stop';

  @override
  String get send => 'Send';

  @override
  String get play => 'Play';

  @override
  String get searchKnowledge => 'Search the documents';

  @override
  String get searchQuery => 'What to look for';

  @override
  String get resultLimit => 'Number of results';

  @override
  String rangeLimit(int min, int max) {
    return 'From $min to $max';
  }

  @override
  String get search => 'Search';

  @override
  String get searching => 'Searching…';

  @override
  String get askAi => 'Ask a question';

  @override
  String get yourQuestion => 'Your question';

  @override
  String get thinking => 'Thinking…';

  @override
  String get ask => 'Ask';

  @override
  String get searchResultsTitle => 'Results';

  @override
  String get noMatchingChunks => 'No matching results found.';

  @override
  String resultsForQuery(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
      zero: 'No results',
    );
    return '$_temp0 for “$query”';
  }

  @override
  String get translationStatus => 'Translation status';

  @override
  String get advanced => 'Advanced options';

  @override
  String get sourceLanguage => 'Translate from';

  @override
  String get targetLanguage => 'Translate to';

  @override
  String get updateKnowledgeBase => 'Update the knowledge base';

  @override
  String get fullRebuild => 'Full rebuild';

  @override
  String get fullRebuildSubtitle =>
      'Rebuilds the knowledge base from scratch (slower).';

  @override
  String get creating => 'Creating…';

  @override
  String get checking => 'Checking…';

  @override
  String get refreshIntervalLabel => 'Refresh interval';

  @override
  String get keepUpdatingAutomatically => 'Keep updating automatically';

  @override
  String get prepareDocument => 'Prepare the document';

  @override
  String get replacePreviousPreparation => 'Replace previous preparation';

  @override
  String get replacePreviousSubtitle =>
      'Use this if you re-uploaded or changed the file.';

  @override
  String get chunkSize => 'Segment size';

  @override
  String get overlapSize => 'Segment overlap';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to continue to your projects';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signingIn => 'Signing in…';

  @override
  String get forgotPasswordQuestion => 'Forgot password?';

  @override
  String get noAccountCreateOne => 'Don\'t have an account? Create one';

  @override
  String get registerTitle => 'Create account';

  @override
  String get registerSubtitle => 'Set up your Voxora account';

  @override
  String get username => 'Username';

  @override
  String get createAccount => 'Create account';

  @override
  String get creatingAccount => 'Creating account…';

  @override
  String get alreadyHaveAccountSignIn => 'Already have an account? Sign in';

  @override
  String get checkYourEmailTitle => 'Check your email';

  @override
  String get checkYourEmailSubtitle => 'One more step to activate your account';

  @override
  String checkYourEmailBody(Object email) {
    return 'We sent a verification link to $email. Open it to activate your account, then sign in.';
  }

  @override
  String get backToSignIn => 'Back to sign in';

  @override
  String get forgotPasswordTitle => 'Forgot password';

  @override
  String get forgotPasswordSubtitle => 'We\'ll email you a link to reset it';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get sending => 'Sending…';

  @override
  String get resetEmailSentGeneric =>
      'If an account with that email exists, a password reset link has been sent.';

  @override
  String resendInSeconds(Object s) {
    return 'Resend in ${s}s';
  }

  @override
  String get resetPasswordTitle => 'Reset password';

  @override
  String get resetPasswordSubtitle => 'Choose a new password for your account';

  @override
  String get resetTokenLabel => 'Reset token';

  @override
  String get resetTokenHint => 'Paste the token from the email link';

  @override
  String get resetTokenRequired => 'Paste the reset token from the email';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get resetPasswordButton => 'Reset password';

  @override
  String get resetting => 'Resetting…';

  @override
  String get passwordChangedTitle => 'Password changed';

  @override
  String get passwordChangedSubtitle => 'Sign in with your new password';

  @override
  String get requestNewLink => 'Request a new link';

  @override
  String get verifyEmailTitle => 'Verify email';

  @override
  String get verifyEmailSubtitle =>
      'Confirm your email address to activate your account';

  @override
  String get verificationTokenLabel => 'Verification token';

  @override
  String get verificationTokenHint => 'Paste the token from the email link';

  @override
  String get verificationTokenRequired =>
      'Paste the verification token from the email';

  @override
  String get verifyEmailButton => 'Verify email';

  @override
  String get verifying => 'Verifying…';

  @override
  String get emailVerifiedTitle => 'Email verified';

  @override
  String get emailVerifiedSubtitle =>
      'Your account is ready — sign in to continue';

  @override
  String get authEmailRequired => 'Enter your email';

  @override
  String get authEmailInvalid => 'Enter a valid email address';

  @override
  String get authPasswordRequired => 'Enter your password';

  @override
  String get authUsernameRequired => 'Enter a username';

  @override
  String get authPasswordRule => 'Password must be 8–128 characters';

  @override
  String get authErrorInvalidCredentials => 'Invalid email or password.';

  @override
  String get authErrorEmailNotVerified =>
      'Your email is not verified yet. Check your inbox for the verification link.';

  @override
  String get authErrorGoogleAccount =>
      'This account uses Google sign-in. Please sign in with Google.';

  @override
  String get authErrorResetLinkExpired =>
      'This link has expired. Request a new one.';

  @override
  String get authErrorResetLinkInvalid =>
      'This link is invalid or was already used. Request a new one.';

  @override
  String get authErrorNetwork =>
      'Couldn\'t reach the server. Check your connection and try again.';

  @override
  String get authErrorGeneric => 'Something went wrong. Please try again.';

  @override
  String get agentInputHint => 'Ask a question…';

  @override
  String get agentNewChat => 'New chat';

  @override
  String get agentHistory => 'Chat history';

  @override
  String get agentNoSessions => 'No conversations yet';

  @override
  String get agentEmptyTitle => 'Ask about your documents';

  @override
  String get agentEmptyBody =>
      'It answers from your project’s documents and remembers the conversation.';

  @override
  String a11yYouMessage(Object message) {
    return 'You said: $message';
  }

  @override
  String a11yAssistantMessage(Object message) {
    return 'Assistant said: $message';
  }

  @override
  String a11yAnswer(Object answer) {
    return 'Answer: $answer';
  }

  @override
  String get agentUntitledSession => 'Untitled chat';

  @override
  String get agentDeleteSession => 'Delete conversation';

  @override
  String get agentDeleteSessionBody =>
      'This conversation will be permanently deleted.';

  @override
  String get logout => 'Sign out';

  @override
  String get logoutConfirmTitle => 'Sign out?';

  @override
  String get logoutConfirmBody =>
      'You\'ll need to sign in again to access your projects.';

  @override
  String get cancel => 'Cancel';

  @override
  String get feedbackPrompt => 'Was this answer helpful?';

  @override
  String get feedbackThanks => 'Thanks for your feedback!';

  @override
  String get feedbackHelpful => 'Helpful';

  @override
  String get feedbackNotHelpful => 'Not helpful';

  @override
  String get feedbackCommentHint => 'What went wrong? (optional)';

  @override
  String get newProject => 'New project';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get googleSignInFailed => 'Google sign-in failed. Please try again.';

  @override
  String get activityLog => 'Activity on this page';

  @override
  String get addAnotherDocument => 'Add another document';

  @override
  String get addDocument => 'Add a document';

  @override
  String get addDocumentHint =>
      'Choose a file and we’ll make it ready for questions.';

  @override
  String get addToProject => 'Add to project';

  @override
  String get adding => 'Adding…';

  @override
  String get appearance => 'Appearance';

  @override
  String get askAiHint =>
      'One question, one answer. Use Chat to ask follow-up questions.';

  @override
  String get askByVoice => 'Ask by voice';

  @override
  String get askByVoiceHint =>
      'Record a question or choose an audio file, then get an answer or its text.';

  @override
  String get backToProjects => 'Back to projects';

  @override
  String get change => 'Change';

  @override
  String get chatNeedsDocuments => 'Add a document first';

  @override
  String get chatNeedsDocumentsBody =>
      'Answers come from the documents in this project, and it has none yet.';

  @override
  String get continueAdding => 'Continue';

  @override
  String get copied => 'Copied';

  @override
  String createdOn(String date) {
    return 'Created $date';
  }

  @override
  String get creatingAudio => 'Creating audio…';

  @override
  String get defaultsWork => 'The usual settings suit most documents.';

  @override
  String get deleting => 'Deleting…';

  @override
  String get documentReady =>
      'Your document is ready. You can ask about it now.';

  @override
  String get download => 'Download';

  @override
  String get downloading => 'Downloading…';

  @override
  String get findTranslation => 'Find an earlier translation';

  @override
  String get getVoiceAnswer => 'Get a voice answer';

  @override
  String get hideTranslation => 'Hide this translation';

  @override
  String get languageAr => 'Arabic';

  @override
  String get languageDe => 'German';

  @override
  String get languageEn => 'English';

  @override
  String get languageEs => 'Spanish';

  @override
  String get languageFr => 'French';

  @override
  String get languageJa => 'Japanese';

  @override
  String get languageKo => 'Korean';

  @override
  String get languagePt => 'Portuguese';

  @override
  String get languageRu => 'Russian';

  @override
  String get languageZh => 'Chinese';

  @override
  String lastUpdated(String time) {
    return 'Last updated $time';
  }

  @override
  String get listenToAnswer => 'Listen to the answer';

  @override
  String get modeAnswer => 'Get an answer';

  @override
  String get modePassages => 'Find passages';

  @override
  String moreActionsFor(Object id) {
    return 'More actions for project $id';
  }

  @override
  String get navAsk => 'Ask';

  @override
  String get navChat => 'Chat';

  @override
  String get navTranslate => 'Translate';

  @override
  String get navVoice => 'Voice';

  @override
  String get noAnswer => 'No answer came back. Try asking in another way.';

  @override
  String get noProjectsHint =>
      'A project holds your documents and the questions you ask about them.';

  @override
  String get openByNumber => 'Open by number';

  @override
  String get openSettings => 'Open settings';

  @override
  String get options => 'Options';

  @override
  String pageNumber(String page) {
    return 'Page $page';
  }

  @override
  String percent(int value) {
    return '$value%';
  }

  @override
  String projectDeleted(Object id) {
    return 'Project $id deleted';
  }

  @override
  String get projectFiles => 'Files in this project';

  @override
  String get recordingReady => 'Recording ready';

  @override
  String get refresh => 'Refresh';

  @override
  String get runOneStep => 'Run one step again';

  @override
  String get searchKnowledgeHint =>
      'Find the parts of your documents that match a phrase.';

  @override
  String sectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sections',
      one: '1 section',
    );
    return '$_temp0';
  }

  @override
  String get sentToModel => 'What the model received';

  @override
  String get showLess => 'Show less';

  @override
  String get showMore => 'Show more';

  @override
  String get showStatus => 'Show status';

  @override
  String sizeBytes(String size) {
    return '$size B';
  }

  @override
  String sizeKilobytes(String size) {
    return '$size KB';
  }

  @override
  String sizeMegabytes(String size) {
    return '$size MB';
  }

  @override
  String sourceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sources',
      one: '1 source',
    );
    return '$_temp0';
  }

  @override
  String get sourcesToUse => 'Number of sources to use';

  @override
  String get spokenLanguage => 'Spoken language';

  @override
  String get spokenLanguageHint =>
      'Two-letter code such as ar or en. Leave empty to detect it.';

  @override
  String get startingTranslation => 'Starting…';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusFailed => 'Failed';

  @override
  String get statusPending => 'Waiting';

  @override
  String get statusProcessing => 'In progress';

  @override
  String stepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get supportedFiles => 'PDF, DOCX, TXT, Markdown, CSV or HTML';

  @override
  String get technicalDetails => 'Technical details';

  @override
  String get textToRead => 'Text to read aloud';

  @override
  String get textToSpeechHint => 'Type a text and listen to it.';

  @override
  String get transcribing => 'Transcribing…';

  @override
  String get translate => 'Translate';

  @override
  String get translateFile => 'Translate a file';

  @override
  String get translateFileHint =>
      'Choose one of the project’s files and get a translated copy.';

  @override
  String get translationFailed =>
      'The translation could not be completed. Please try again.';

  @override
  String translationNumber(Object number) {
    return 'Translation number: $number';
  }

  @override
  String get translationNumberLabel => 'Translation number';

  @override
  String get translationRunning => 'You can keep using the app meanwhile.';

  @override
  String get translationSaved => 'Translation saved';

  @override
  String get uploadOnly => 'Upload only (for translation)';

  @override
  String msgSegmentSizeRange(String min, String max) {
    return 'Segment size must be between $min and $max.';
  }

  @override
  String msgSegmentOverlapRange(String min, String max) {
    return 'Segment overlap must be between $min and $max.';
  }

  @override
  String msgNumberRange(String min, String max) {
    return 'The number must be between $min and $max.';
  }

  @override
  String msgSelected(String name) {
    return 'Selected $name';
  }

  @override
  String msgUploading(String name) {
    return 'Uploading $name';
  }

  @override
  String msgUploaded(String name) {
    return 'Uploaded $name';
  }

  @override
  String msgPrepared(String count) {
    return 'Document prepared: $count sections';
  }

  @override
  String get msgServerReturnedEmptyAudioResponse =>
      'The server returned an empty audio response.';

  @override
  String get msgSegmentOverlapSmallerThanSegment =>
      'Segment overlap must be smaller than the segment size.';

  @override
  String get msgFileCannotReadOnDevice =>
      'This file cannot be read on this device. Choose another one.';

  @override
  String get msgFileTypeSupported => 'This file type is not supported.';

  @override
  String get msgFileListCouldOpened => 'The file list could not be opened.';

  @override
  String get msgChooseFileBeforeUploading => 'Choose a file before uploading.';

  @override
  String get msgUploadFailed => 'Upload failed. Please try again.';

  @override
  String get msgUploadFileFirst => 'Upload a file first.';

  @override
  String get msgPreparingDocument => 'Preparing the document';

  @override
  String get msgDocumentCouldPrepared =>
      'The document could not be prepared. Please try again.';

  @override
  String get msgPrepareDocumentFirst => 'Prepare the document first.';

  @override
  String get msgUpdatingKnowledgeBase => 'Updating the knowledge base';

  @override
  String get msgDocumentReady => 'The document is ready';

  @override
  String get msgCouldntUpdateKnowledgeBase =>
      'Couldn’t update the knowledge base. Please try again.';

  @override
  String get msgSegmentSizeNumber => 'Segment size must be a number.';

  @override
  String get msgSegmentOverlapNumber => 'Segment overlap must be a number.';

  @override
  String get msgCorrectSegmentSettings =>
      'Correct the segment settings and try again.';

  @override
  String get msgEnterProjectNumber => 'Enter a project number.';

  @override
  String get msgProjectNumber1More => 'The project number must be 1 or more.';

  @override
  String get msgCouldntCreateProject =>
      'Couldn’t create the project. Please try again.';

  @override
  String get msgCouldntSaveProjectRecents =>
      'Couldn’t save this project to Recents. Please try again.';

  @override
  String get msgCouldntDeleteProject =>
      'Couldn’t delete this project. Please try again.';

  @override
  String get msgSomethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get msgCouldntReachServerCheckYour =>
      'Couldn’t reach the server. Check your connection and try again.';

  @override
  String get msgRequestTookTooLong =>
      'The request took too long. Please try again.';

  @override
  String get msgReceivedUnexpectedResponse =>
      'We received an unexpected response. Please try again.';

  @override
  String get msgRequestLooksInvalidCheck =>
      'That request looks invalid. Please check and try again.';

  @override
  String get msgDontHavePermission => 'You don’t have permission to do that.';

  @override
  String get msgCouldntFindWhatRequested =>
      'We couldn’t find what you requested.';

  @override
  String get msgServerErrorMoment =>
      'Server error. Please try again in a moment.';

  @override
  String get msgAiLimit =>
      'The AI service has reached its usage limit. Please try again later.';

  @override
  String get msgAiDown =>
      'The AI service is not available right now. Please try again later.';

  @override
  String get msgNoTextInFile => 'No text could be read from this file.';

  @override
  String get msgAnswerCutOff => 'The answer was cut off. Please try again.';

  @override
  String get msgMicrophoneAccessOffEnableSystem =>
      'Microphone access is off. Enable it in system settings.';

  @override
  String get msgRecordingAvailableOnDevice =>
      'Recording is not available on this device.';

  @override
  String get msgCouldStartRecording => 'Could not start recording.';

  @override
  String get msgCouldStopRecording => 'Could not stop recording.';

  @override
  String get msgNoRecordingCaptured => 'No recording was captured.';

  @override
  String get msgAudioFileMissingRecord =>
      'Audio file is missing. Record again.';

  @override
  String get msgNoSpeechDetected => 'No speech was detected.';

  @override
  String get msgRecordAudioPickFileFirst =>
      'Record audio or pick a file first.';

  @override
  String get msgAudioFileMissingRecordPick =>
      'Audio file is missing. Record or pick again.';

  @override
  String get msgEnterTextSpeak => 'Enter text to speak.';

  @override
  String get msgVoiceChatFailed => 'Voice chat failed. Please try again.';

  @override
  String get msgThereNoAudioPlayYet => 'There is no audio to play yet.';

  @override
  String get msgLastAnswerCameWithoutAudio =>
      'The last answer came without audio.';

  @override
  String get msgPlaybackFailed => 'Playback failed.';

  @override
  String get msgCouldntSubmitFeedback =>
      'Couldn’t submit feedback. Please try again.';

  @override
  String get msgQuestionCouldAnswered =>
      'The question could not be answered. Please try again.';

  @override
  String get msgCouldntLoadConversations => 'Couldn’t load conversations.';

  @override
  String get msgCouldntOpenConversation => 'Couldn’t open that conversation.';

  @override
  String get msgCouldntDeleteConversation =>
      'Couldn’t delete that conversation.';

  @override
  String get msgChooseFileFirst => 'Choose a file first.';

  @override
  String get msgChooseTwoDifferentLanguages =>
      'Choose two different languages.';

  @override
  String get msgTranslationCouldStarted =>
      'The translation could not be started. Please try again.';

  @override
  String get msgEnterTranslationNumber => 'Enter a translation number.';

  @override
  String get msgCouldntRefreshStatus =>
      'Couldn’t refresh the status. Please try again.';

  @override
  String get msgStartTranslationFirst => 'Start a translation first.';

  @override
  String get msgTranslationFinishedYet =>
      'The translation is not finished yet.';

  @override
  String get msgTranslationNumberValid =>
      'The translation number is not valid.';

  @override
  String get msgCouldntDownloadFile =>
      'Couldn’t download the file. Please try again.';

  @override
  String get msgEnterSomethingSearch => 'Enter something to search for.';

  @override
  String get msgCouldntSearchRightNow =>
      'Couldn’t search right now. Please try again.';

  @override
  String get msgEnterQuestionFirst => 'Enter a question first.';

  @override
  String get msgCouldntGenerateAnswer =>
      'Couldn’t generate an answer. Please try again.';

  @override
  String get msgHaveAccessProject => 'You do not have access to this project';

  @override
  String get msgProjectFound => 'Project not found';

  @override
  String get msgTooManyAttemptsLater =>
      'Too many attempts. Please try again later.';

  @override
  String get msgTranslationJobFound => 'Translation job not found';

  @override
  String get msgAgentSessionFound => 'Agent session not found';

  @override
  String get msgSpeechToTextFailed =>
      'Speech-to-text failed. Please try again.';

  @override
  String get msgTextToSpeechFailed =>
      'Text-to-speech failed. Please try again.';

  @override
  String get notAddedYet => 'Ready to add';

  @override
  String get homeHeadline => 'Your documents answer your questions';
}
