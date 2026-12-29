import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Voxora'**
  String get appTitle;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @goToProjects.
  ///
  /// In en, this message translates to:
  /// **'Go to projects'**
  String get goToProjects;

  /// No description provided for @routeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Route not found: {location}'**
  String routeNotFound(Object location);

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @onboardingOrganizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Organize knowledge'**
  String get onboardingOrganizeTitle;

  /// No description provided for @onboardingOrganizeBody.
  ///
  /// In en, this message translates to:
  /// **'Create project spaces for documents, questions, translations, and voice notes.'**
  String get onboardingOrganizeBody;

  /// No description provided for @onboardingAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask with context'**
  String get onboardingAskTitle;

  /// No description provided for @onboardingAskBody.
  ///
  /// In en, this message translates to:
  /// **'Upload files, index them, and get answers grounded in your own material.'**
  String get onboardingAskBody;

  /// No description provided for @onboardingFormatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Work across formats'**
  String get onboardingFormatsTitle;

  /// No description provided for @onboardingFormatsBody.
  ///
  /// In en, this message translates to:
  /// **'Move between search, translation, and audio workflows from one focused workspace.'**
  String get onboardingFormatsBody;

  /// No description provided for @openProject.
  ///
  /// In en, this message translates to:
  /// **'Open project'**
  String get openProject;

  /// No description provided for @yourProjects.
  ///
  /// In en, this message translates to:
  /// **'Your projects'**
  String get yourProjects;

  /// No description provided for @noProjectsYet.
  ///
  /// In en, this message translates to:
  /// **'No projects yet.'**
  String get noProjectsYet;

  /// No description provided for @couldNotLoadProjects.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load your projects.'**
  String get couldNotLoadProjects;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @projectId.
  ///
  /// In en, this message translates to:
  /// **'Project number'**
  String get projectId;

  /// No description provided for @projectIdHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 42'**
  String get projectIdHint;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @couldNotDeleteProject.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete Project {id}.'**
  String couldNotDeleteProject(int id);

  /// No description provided for @projectNumber.
  ///
  /// In en, this message translates to:
  /// **'Project {id}'**
  String projectNumber(Object id);

  /// No description provided for @deleteProjectConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Project {id}?'**
  String deleteProjectConfirmTitle(Object id);

  /// No description provided for @deleteProjectConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Its files, index and answers will be permanently deleted.'**
  String get deleteProjectConfirmBody;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @stepUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get stepUpload;

  /// No description provided for @stepPrepare.
  ///
  /// In en, this message translates to:
  /// **'Read and split the text'**
  String get stepPrepare;

  /// No description provided for @stepIndex.
  ///
  /// In en, this message translates to:
  /// **'Make it searchable'**
  String get stepIndex;

  /// No description provided for @chooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a file'**
  String get chooseFile;

  /// No description provided for @selectFileToTranslate.
  ///
  /// In en, this message translates to:
  /// **'Select a file to translate'**
  String get selectFileToTranslate;

  /// No description provided for @noFilesInProject.
  ///
  /// In en, this message translates to:
  /// **'No files in this project yet.'**
  String get noFilesInProject;

  /// No description provided for @couldNotLoadFiles.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load this project’s files.'**
  String get couldNotLoadFiles;

  /// No description provided for @synthesize.
  ///
  /// In en, this message translates to:
  /// **'Create audio'**
  String get synthesize;

  /// No description provided for @pickAudioFile.
  ///
  /// In en, this message translates to:
  /// **'Choose an audio file'**
  String get pickAudioFile;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @secondsWithCount.
  ///
  /// In en, this message translates to:
  /// **'{s} seconds'**
  String secondsWithCount(Object s);

  /// No description provided for @askPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask & Search'**
  String get askPageTitle;

  /// No description provided for @micAccessOff.
  ///
  /// In en, this message translates to:
  /// **'Microphone access is off. Enable it in system settings.'**
  String get micAccessOff;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @speechToText.
  ///
  /// In en, this message translates to:
  /// **'Turn it into text'**
  String get speechToText;

  /// No description provided for @textToSpeech.
  ///
  /// In en, this message translates to:
  /// **'Read text aloud'**
  String get textToSpeech;

  /// No description provided for @transcript.
  ///
  /// In en, this message translates to:
  /// **'Transcript'**
  String get transcript;

  /// No description provided for @answerLabel.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get answerLabel;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @recording.
  ///
  /// In en, this message translates to:
  /// **'Recording…'**
  String get recording;

  /// No description provided for @tapToRecord.
  ///
  /// In en, this message translates to:
  /// **'Tap to record'**
  String get tapToRecord;

  /// No description provided for @pressStopWhenDone.
  ///
  /// In en, this message translates to:
  /// **'Press stop when done'**
  String get pressStopWhenDone;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @searchKnowledge.
  ///
  /// In en, this message translates to:
  /// **'Search the documents'**
  String get searchKnowledge;

  /// No description provided for @searchQuery.
  ///
  /// In en, this message translates to:
  /// **'What to look for'**
  String get searchQuery;

  /// No description provided for @resultLimit.
  ///
  /// In en, this message translates to:
  /// **'Number of results'**
  String get resultLimit;

  /// No description provided for @rangeLimit.
  ///
  /// In en, this message translates to:
  /// **'From {min} to {max}'**
  String rangeLimit(int min, int max);

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get searching;

  /// No description provided for @askAi.
  ///
  /// In en, this message translates to:
  /// **'Ask a question'**
  String get askAi;

  /// No description provided for @yourQuestion.
  ///
  /// In en, this message translates to:
  /// **'Your question'**
  String get yourQuestion;

  /// No description provided for @thinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking…'**
  String get thinking;

  /// No description provided for @ask.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get ask;

  /// No description provided for @searchResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get searchResultsTitle;

  /// No description provided for @noMatchingChunks.
  ///
  /// In en, this message translates to:
  /// **'No matching results found.'**
  String get noMatchingChunks;

  /// No description provided for @resultsForQuery.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No results} one{1 result} other{{count} results}} for “{query}”'**
  String resultsForQuery(int count, String query);

  /// No description provided for @translationStatus.
  ///
  /// In en, this message translates to:
  /// **'Translation status'**
  String get translationStatus;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced options'**
  String get advanced;

  /// No description provided for @sourceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Translate from'**
  String get sourceLanguage;

  /// No description provided for @targetLanguage.
  ///
  /// In en, this message translates to:
  /// **'Translate to'**
  String get targetLanguage;

  /// No description provided for @updateKnowledgeBase.
  ///
  /// In en, this message translates to:
  /// **'Update the knowledge base'**
  String get updateKnowledgeBase;

  /// No description provided for @fullRebuild.
  ///
  /// In en, this message translates to:
  /// **'Full rebuild'**
  String get fullRebuild;

  /// No description provided for @fullRebuildSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Rebuilds the knowledge base from scratch (slower).'**
  String get fullRebuildSubtitle;

  /// No description provided for @creating.
  ///
  /// In en, this message translates to:
  /// **'Creating…'**
  String get creating;

  /// No description provided for @checking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get checking;

  /// No description provided for @refreshIntervalLabel.
  ///
  /// In en, this message translates to:
  /// **'Refresh interval'**
  String get refreshIntervalLabel;

  /// No description provided for @keepUpdatingAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Keep updating automatically'**
  String get keepUpdatingAutomatically;

  /// No description provided for @prepareDocument.
  ///
  /// In en, this message translates to:
  /// **'Prepare the document'**
  String get prepareDocument;

  /// No description provided for @replacePreviousPreparation.
  ///
  /// In en, this message translates to:
  /// **'Replace previous preparation'**
  String get replacePreviousPreparation;

  /// No description provided for @replacePreviousSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use this if you re-uploaded or changed the file.'**
  String get replacePreviousSubtitle;

  /// No description provided for @chunkSize.
  ///
  /// In en, this message translates to:
  /// **'Segment size'**
  String get chunkSize;

  /// No description provided for @overlapSize.
  ///
  /// In en, this message translates to:
  /// **'Segment overlap'**
  String get overlapSize;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue to your projects'**
  String get loginSubtitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get emailHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get signingIn;

  /// No description provided for @forgotPasswordQuestion.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordQuestion;

  /// No description provided for @noAccountCreateOne.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Create one'**
  String get noAccountCreateOne;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your Voxora account'**
  String get registerSubtitle;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @creatingAccount.
  ///
  /// In en, this message translates to:
  /// **'Creating account…'**
  String get creatingAccount;

  /// No description provided for @alreadyHaveAccountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get alreadyHaveAccountSignIn;

  /// No description provided for @checkYourEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get checkYourEmailTitle;

  /// No description provided for @checkYourEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One more step to activate your account'**
  String get checkYourEmailSubtitle;

  /// No description provided for @checkYourEmailBody.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification link to {email}. Open it to activate your account, then sign in.'**
  String checkYourEmailBody(Object email);

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToSignIn;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll email you a link to reset it'**
  String get forgotPasswordSubtitle;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get sending;

  /// No description provided for @resetEmailSentGeneric.
  ///
  /// In en, this message translates to:
  /// **'If an account with that email exists, a password reset link has been sent.'**
  String get resetEmailSentGeneric;

  /// No description provided for @resendInSeconds.
  ///
  /// In en, this message translates to:
  /// **'Resend in {s}s'**
  String resendInSeconds(Object s);

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password for your account'**
  String get resetPasswordSubtitle;

  /// No description provided for @resetTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Reset token'**
  String get resetTokenLabel;

  /// No description provided for @resetTokenHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the token from the email link'**
  String get resetTokenHint;

  /// No description provided for @resetTokenRequired.
  ///
  /// In en, this message translates to:
  /// **'Paste the reset token from the email'**
  String get resetTokenRequired;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @resetPasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPasswordButton;

  /// No description provided for @resetting.
  ///
  /// In en, this message translates to:
  /// **'Resetting…'**
  String get resetting;

  /// No description provided for @passwordChangedTitle.
  ///
  /// In en, this message translates to:
  /// **'Password changed'**
  String get passwordChangedTitle;

  /// No description provided for @passwordChangedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your new password'**
  String get passwordChangedSubtitle;

  /// No description provided for @requestNewLink.
  ///
  /// In en, this message translates to:
  /// **'Request a new link'**
  String get requestNewLink;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify email'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email address to activate your account'**
  String get verifyEmailSubtitle;

  /// No description provided for @verificationTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Verification token'**
  String get verificationTokenLabel;

  /// No description provided for @verificationTokenHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the token from the email link'**
  String get verificationTokenHint;

  /// No description provided for @verificationTokenRequired.
  ///
  /// In en, this message translates to:
  /// **'Paste the verification token from the email'**
  String get verificationTokenRequired;

  /// No description provided for @verifyEmailButton.
  ///
  /// In en, this message translates to:
  /// **'Verify email'**
  String get verifyEmailButton;

  /// No description provided for @verifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying…'**
  String get verifying;

  /// No description provided for @emailVerifiedTitle.
  ///
  /// In en, this message translates to:
  /// **'Email verified'**
  String get emailVerifiedTitle;

  /// No description provided for @emailVerifiedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your account is ready — sign in to continue'**
  String get emailVerifiedSubtitle;

  /// No description provided for @authEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get authEmailRequired;

  /// No description provided for @authEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get authEmailInvalid;

  /// No description provided for @authPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get authPasswordRequired;

  /// No description provided for @authUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a username'**
  String get authUsernameRequired;

  /// No description provided for @authPasswordRule.
  ///
  /// In en, this message translates to:
  /// **'Password must be 8–128 characters'**
  String get authPasswordRule;

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password.'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Your email is not verified yet. Check your inbox for the verification link.'**
  String get authErrorEmailNotVerified;

  /// No description provided for @authErrorGoogleAccount.
  ///
  /// In en, this message translates to:
  /// **'This account uses Google sign-in. Please sign in with Google.'**
  String get authErrorGoogleAccount;

  /// No description provided for @authErrorResetLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'This link has expired. Request a new one.'**
  String get authErrorResetLinkExpired;

  /// No description provided for @authErrorResetLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'This link is invalid or was already used. Request a new one.'**
  String get authErrorResetLinkInvalid;

  /// No description provided for @authErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the server. Check your connection and try again.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authErrorGeneric;

  /// No description provided for @agentInputHint.
  ///
  /// In en, this message translates to:
  /// **'Ask a question…'**
  String get agentInputHint;

  /// No description provided for @agentNewChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get agentNewChat;

  /// No description provided for @agentHistory.
  ///
  /// In en, this message translates to:
  /// **'Chat history'**
  String get agentHistory;

  /// No description provided for @agentNoSessions.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get agentNoSessions;

  /// No description provided for @agentEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask about your documents'**
  String get agentEmptyTitle;

  /// No description provided for @agentEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'It answers from your project’s documents and remembers the conversation.'**
  String get agentEmptyBody;

  /// No description provided for @a11yYouMessage.
  ///
  /// In en, this message translates to:
  /// **'You said: {message}'**
  String a11yYouMessage(Object message);

  /// No description provided for @a11yAssistantMessage.
  ///
  /// In en, this message translates to:
  /// **'Assistant said: {message}'**
  String a11yAssistantMessage(Object message);

  /// No description provided for @a11yAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer: {answer}'**
  String a11yAnswer(Object answer);

  /// No description provided for @agentUntitledSession.
  ///
  /// In en, this message translates to:
  /// **'Untitled chat'**
  String get agentUntitledSession;

  /// No description provided for @agentDeleteSession.
  ///
  /// In en, this message translates to:
  /// **'Delete conversation'**
  String get agentDeleteSession;

  /// No description provided for @agentDeleteSessionBody.
  ///
  /// In en, this message translates to:
  /// **'This conversation will be permanently deleted.'**
  String get agentDeleteSessionBody;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get logout;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ll need to sign in again to access your projects.'**
  String get logoutConfirmBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @feedbackPrompt.
  ///
  /// In en, this message translates to:
  /// **'Was this answer helpful?'**
  String get feedbackPrompt;

  /// No description provided for @feedbackThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your feedback!'**
  String get feedbackThanks;

  /// No description provided for @feedbackHelpful.
  ///
  /// In en, this message translates to:
  /// **'Helpful'**
  String get feedbackHelpful;

  /// No description provided for @feedbackNotHelpful.
  ///
  /// In en, this message translates to:
  /// **'Not helpful'**
  String get feedbackNotHelpful;

  /// No description provided for @feedbackCommentHint.
  ///
  /// In en, this message translates to:
  /// **'What went wrong? (optional)'**
  String get feedbackCommentHint;

  /// No description provided for @newProject.
  ///
  /// In en, this message translates to:
  /// **'New project'**
  String get newProject;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @googleSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed. Please try again.'**
  String get googleSignInFailed;

  /// No description provided for @activityLog.
  ///
  /// In en, this message translates to:
  /// **'Activity on this page'**
  String get activityLog;

  /// No description provided for @addAnotherDocument.
  ///
  /// In en, this message translates to:
  /// **'Add another document'**
  String get addAnotherDocument;

  /// No description provided for @addDocument.
  ///
  /// In en, this message translates to:
  /// **'Add a document'**
  String get addDocument;

  /// No description provided for @addDocumentHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a file and we’ll make it ready for questions.'**
  String get addDocumentHint;

  /// No description provided for @addToProject.
  ///
  /// In en, this message translates to:
  /// **'Add to project'**
  String get addToProject;

  /// No description provided for @adding.
  ///
  /// In en, this message translates to:
  /// **'Adding…'**
  String get adding;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @askAiHint.
  ///
  /// In en, this message translates to:
  /// **'One question, one answer. Use Chat to ask follow-up questions.'**
  String get askAiHint;

  /// No description provided for @askByVoice.
  ///
  /// In en, this message translates to:
  /// **'Ask by voice'**
  String get askByVoice;

  /// No description provided for @askByVoiceHint.
  ///
  /// In en, this message translates to:
  /// **'Record a question or choose an audio file, then get an answer or its text.'**
  String get askByVoiceHint;

  /// No description provided for @backToProjects.
  ///
  /// In en, this message translates to:
  /// **'Back to projects'**
  String get backToProjects;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @chatNeedsDocuments.
  ///
  /// In en, this message translates to:
  /// **'Add a document first'**
  String get chatNeedsDocuments;

  /// No description provided for @chatNeedsDocumentsBody.
  ///
  /// In en, this message translates to:
  /// **'Answers come from the documents in this project, and it has none yet.'**
  String get chatNeedsDocumentsBody;

  /// No description provided for @continueAdding.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAdding;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @createdOn.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String createdOn(String date);

  /// No description provided for @creatingAudio.
  ///
  /// In en, this message translates to:
  /// **'Creating audio…'**
  String get creatingAudio;

  /// No description provided for @defaultsWork.
  ///
  /// In en, this message translates to:
  /// **'The usual settings suit most documents.'**
  String get defaultsWork;

  /// No description provided for @deleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting…'**
  String get deleting;

  /// No description provided for @documentReady.
  ///
  /// In en, this message translates to:
  /// **'Your document is ready. You can ask about it now.'**
  String get documentReady;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get downloading;

  /// No description provided for @findTranslation.
  ///
  /// In en, this message translates to:
  /// **'Find an earlier translation'**
  String get findTranslation;

  /// No description provided for @getVoiceAnswer.
  ///
  /// In en, this message translates to:
  /// **'Get a voice answer'**
  String get getVoiceAnswer;

  /// No description provided for @hideTranslation.
  ///
  /// In en, this message translates to:
  /// **'Hide this translation'**
  String get hideTranslation;

  /// No description provided for @languageAr.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageAr;

  /// No description provided for @languageDe.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get languageDe;

  /// No description provided for @languageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @languageEs.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get languageEs;

  /// No description provided for @languageFr.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get languageFr;

  /// No description provided for @languageJa.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get languageJa;

  /// No description provided for @languageKo.
  ///
  /// In en, this message translates to:
  /// **'Korean'**
  String get languageKo;

  /// No description provided for @languagePt.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get languagePt;

  /// No description provided for @languageRu.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get languageRu;

  /// No description provided for @languageZh.
  ///
  /// In en, this message translates to:
  /// **'Chinese'**
  String get languageZh;

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated {time}'**
  String lastUpdated(String time);

  /// No description provided for @listenToAnswer.
  ///
  /// In en, this message translates to:
  /// **'Listen to the answer'**
  String get listenToAnswer;

  /// No description provided for @modeAnswer.
  ///
  /// In en, this message translates to:
  /// **'Get an answer'**
  String get modeAnswer;

  /// No description provided for @modePassages.
  ///
  /// In en, this message translates to:
  /// **'Find passages'**
  String get modePassages;

  /// No description provided for @moreActionsFor.
  ///
  /// In en, this message translates to:
  /// **'More actions for project {id}'**
  String moreActionsFor(Object id);

  /// No description provided for @navAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get navAsk;

  /// No description provided for @navChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get navChat;

  /// No description provided for @navTranslate.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get navTranslate;

  /// No description provided for @navVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get navVoice;

  /// No description provided for @noAnswer.
  ///
  /// In en, this message translates to:
  /// **'No answer came back. Try asking in another way.'**
  String get noAnswer;

  /// No description provided for @noProjectsHint.
  ///
  /// In en, this message translates to:
  /// **'A project holds your documents and the questions you ask about them.'**
  String get noProjectsHint;

  /// No description provided for @openByNumber.
  ///
  /// In en, this message translates to:
  /// **'Open by number'**
  String get openByNumber;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @pageNumber.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String pageNumber(String page);

  /// No description provided for @percent.
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String percent(int value);

  /// No description provided for @projectDeleted.
  ///
  /// In en, this message translates to:
  /// **'Project {id} deleted'**
  String projectDeleted(Object id);

  /// No description provided for @projectFiles.
  ///
  /// In en, this message translates to:
  /// **'Files in this project'**
  String get projectFiles;

  /// No description provided for @recordingReady.
  ///
  /// In en, this message translates to:
  /// **'Recording ready'**
  String get recordingReady;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @runOneStep.
  ///
  /// In en, this message translates to:
  /// **'Run one step again'**
  String get runOneStep;

  /// No description provided for @searchKnowledgeHint.
  ///
  /// In en, this message translates to:
  /// **'Find the parts of your documents that match a phrase.'**
  String get searchKnowledgeHint;

  /// No description provided for @sectionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 section} other{{count} sections}}'**
  String sectionCount(int count);

  /// No description provided for @sentToModel.
  ///
  /// In en, this message translates to:
  /// **'What the model received'**
  String get sentToModel;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// No description provided for @showStatus.
  ///
  /// In en, this message translates to:
  /// **'Show status'**
  String get showStatus;

  /// No description provided for @sizeBytes.
  ///
  /// In en, this message translates to:
  /// **'{size} B'**
  String sizeBytes(String size);

  /// No description provided for @sizeKilobytes.
  ///
  /// In en, this message translates to:
  /// **'{size} KB'**
  String sizeKilobytes(String size);

  /// No description provided for @sizeMegabytes.
  ///
  /// In en, this message translates to:
  /// **'{size} MB'**
  String sizeMegabytes(String size);

  /// No description provided for @sourceCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 source} other{{count} sources}}'**
  String sourceCount(int count);

  /// No description provided for @sourcesToUse.
  ///
  /// In en, this message translates to:
  /// **'Number of sources to use'**
  String get sourcesToUse;

  /// No description provided for @spokenLanguage.
  ///
  /// In en, this message translates to:
  /// **'Spoken language'**
  String get spokenLanguage;

  /// No description provided for @spokenLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Two-letter code such as ar or en. Leave empty to detect it.'**
  String get spokenLanguageHint;

  /// No description provided for @startingTranslation.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get startingTranslation;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get statusPending;

  /// No description provided for @statusProcessing.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get statusProcessing;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepOf(int current, int total);

  /// No description provided for @supportedFiles.
  ///
  /// In en, this message translates to:
  /// **'PDF, DOCX, TXT, Markdown, CSV or HTML'**
  String get supportedFiles;

  /// No description provided for @technicalDetails.
  ///
  /// In en, this message translates to:
  /// **'Technical details'**
  String get technicalDetails;

  /// No description provided for @textToRead.
  ///
  /// In en, this message translates to:
  /// **'Text to read aloud'**
  String get textToRead;

  /// No description provided for @textToSpeechHint.
  ///
  /// In en, this message translates to:
  /// **'Type a text and listen to it.'**
  String get textToSpeechHint;

  /// No description provided for @transcribing.
  ///
  /// In en, this message translates to:
  /// **'Transcribing…'**
  String get transcribing;

  /// No description provided for @translate.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get translate;

  /// No description provided for @translateFile.
  ///
  /// In en, this message translates to:
  /// **'Translate a file'**
  String get translateFile;

  /// No description provided for @translateFileHint.
  ///
  /// In en, this message translates to:
  /// **'Choose one of the project’s files and get a translated copy.'**
  String get translateFileHint;

  /// No description provided for @translationFailed.
  ///
  /// In en, this message translates to:
  /// **'The translation could not be completed. Please try again.'**
  String get translationFailed;

  /// No description provided for @translationNumber.
  ///
  /// In en, this message translates to:
  /// **'Translation number: {number}'**
  String translationNumber(Object number);

  /// No description provided for @translationNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Translation number'**
  String get translationNumberLabel;

  /// No description provided for @translationRunning.
  ///
  /// In en, this message translates to:
  /// **'You can keep using the app meanwhile.'**
  String get translationRunning;

  /// No description provided for @translationSaved.
  ///
  /// In en, this message translates to:
  /// **'Translation saved'**
  String get translationSaved;

  /// No description provided for @uploadOnly.
  ///
  /// In en, this message translates to:
  /// **'Upload only (for translation)'**
  String get uploadOnly;

  /// No description provided for @msgSegmentSizeRange.
  ///
  /// In en, this message translates to:
  /// **'Segment size must be between {min} and {max}.'**
  String msgSegmentSizeRange(String min, String max);

  /// No description provided for @msgSegmentOverlapRange.
  ///
  /// In en, this message translates to:
  /// **'Segment overlap must be between {min} and {max}.'**
  String msgSegmentOverlapRange(String min, String max);

  /// No description provided for @msgNumberRange.
  ///
  /// In en, this message translates to:
  /// **'The number must be between {min} and {max}.'**
  String msgNumberRange(String min, String max);

  /// No description provided for @msgSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected {name}'**
  String msgSelected(String name);

  /// No description provided for @msgUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading {name}'**
  String msgUploading(String name);

  /// No description provided for @msgUploaded.
  ///
  /// In en, this message translates to:
  /// **'Uploaded {name}'**
  String msgUploaded(String name);

  /// No description provided for @msgPrepared.
  ///
  /// In en, this message translates to:
  /// **'Document prepared: {count} sections'**
  String msgPrepared(String count);

  /// No description provided for @msgServerReturnedEmptyAudioResponse.
  ///
  /// In en, this message translates to:
  /// **'The server returned an empty audio response.'**
  String get msgServerReturnedEmptyAudioResponse;

  /// No description provided for @msgSegmentOverlapSmallerThanSegment.
  ///
  /// In en, this message translates to:
  /// **'Segment overlap must be smaller than the segment size.'**
  String get msgSegmentOverlapSmallerThanSegment;

  /// No description provided for @msgFileCannotReadOnDevice.
  ///
  /// In en, this message translates to:
  /// **'This file cannot be read on this device. Choose another one.'**
  String get msgFileCannotReadOnDevice;

  /// No description provided for @msgFileTypeSupported.
  ///
  /// In en, this message translates to:
  /// **'This file type is not supported.'**
  String get msgFileTypeSupported;

  /// No description provided for @msgFileListCouldOpened.
  ///
  /// In en, this message translates to:
  /// **'The file list could not be opened.'**
  String get msgFileListCouldOpened;

  /// No description provided for @msgChooseFileBeforeUploading.
  ///
  /// In en, this message translates to:
  /// **'Choose a file before uploading.'**
  String get msgChooseFileBeforeUploading;

  /// No description provided for @msgUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Upload failed. Please try again.'**
  String get msgUploadFailed;

  /// No description provided for @msgUploadFileFirst.
  ///
  /// In en, this message translates to:
  /// **'Upload a file first.'**
  String get msgUploadFileFirst;

  /// No description provided for @msgPreparingDocument.
  ///
  /// In en, this message translates to:
  /// **'Preparing the document'**
  String get msgPreparingDocument;

  /// No description provided for @msgDocumentCouldPrepared.
  ///
  /// In en, this message translates to:
  /// **'The document could not be prepared. Please try again.'**
  String get msgDocumentCouldPrepared;

  /// No description provided for @msgPrepareDocumentFirst.
  ///
  /// In en, this message translates to:
  /// **'Prepare the document first.'**
  String get msgPrepareDocumentFirst;

  /// No description provided for @msgUpdatingKnowledgeBase.
  ///
  /// In en, this message translates to:
  /// **'Updating the knowledge base'**
  String get msgUpdatingKnowledgeBase;

  /// No description provided for @msgDocumentReady.
  ///
  /// In en, this message translates to:
  /// **'The document is ready'**
  String get msgDocumentReady;

  /// No description provided for @msgCouldntUpdateKnowledgeBase.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t update the knowledge base. Please try again.'**
  String get msgCouldntUpdateKnowledgeBase;

  /// No description provided for @msgSegmentSizeNumber.
  ///
  /// In en, this message translates to:
  /// **'Segment size must be a number.'**
  String get msgSegmentSizeNumber;

  /// No description provided for @msgSegmentOverlapNumber.
  ///
  /// In en, this message translates to:
  /// **'Segment overlap must be a number.'**
  String get msgSegmentOverlapNumber;

  /// No description provided for @msgCorrectSegmentSettings.
  ///
  /// In en, this message translates to:
  /// **'Correct the segment settings and try again.'**
  String get msgCorrectSegmentSettings;

  /// No description provided for @msgEnterProjectNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a project number.'**
  String get msgEnterProjectNumber;

  /// No description provided for @msgProjectNumber1More.
  ///
  /// In en, this message translates to:
  /// **'The project number must be 1 or more.'**
  String get msgProjectNumber1More;

  /// No description provided for @msgCouldntCreateProject.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t create the project. Please try again.'**
  String get msgCouldntCreateProject;

  /// No description provided for @msgCouldntSaveProjectRecents.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save this project to Recents. Please try again.'**
  String get msgCouldntSaveProjectRecents;

  /// No description provided for @msgCouldntDeleteProject.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t delete this project. Please try again.'**
  String get msgCouldntDeleteProject;

  /// No description provided for @msgSomethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get msgSomethingWentWrong;

  /// No description provided for @msgCouldntReachServerCheckYour.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t reach the server. Check your connection and try again.'**
  String get msgCouldntReachServerCheckYour;

  /// No description provided for @msgRequestTookTooLong.
  ///
  /// In en, this message translates to:
  /// **'The request took too long. Please try again.'**
  String get msgRequestTookTooLong;

  /// No description provided for @msgReceivedUnexpectedResponse.
  ///
  /// In en, this message translates to:
  /// **'We received an unexpected response. Please try again.'**
  String get msgReceivedUnexpectedResponse;

  /// No description provided for @msgRequestLooksInvalidCheck.
  ///
  /// In en, this message translates to:
  /// **'That request looks invalid. Please check and try again.'**
  String get msgRequestLooksInvalidCheck;

  /// No description provided for @msgDontHavePermission.
  ///
  /// In en, this message translates to:
  /// **'You don’t have permission to do that.'**
  String get msgDontHavePermission;

  /// No description provided for @msgCouldntFindWhatRequested.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find what you requested.'**
  String get msgCouldntFindWhatRequested;

  /// No description provided for @msgServerErrorMoment.
  ///
  /// In en, this message translates to:
  /// **'Server error. Please try again in a moment.'**
  String get msgServerErrorMoment;

  /// No description provided for @msgAiLimit.
  ///
  /// In en, this message translates to:
  /// **'The AI service has reached its usage limit. Please try again later.'**
  String get msgAiLimit;

  /// No description provided for @msgAiDown.
  ///
  /// In en, this message translates to:
  /// **'The AI service is not available right now. Please try again later.'**
  String get msgAiDown;

  /// No description provided for @msgNoTextInFile.
  ///
  /// In en, this message translates to:
  /// **'No text could be read from this file.'**
  String get msgNoTextInFile;

  /// No description provided for @msgAnswerCutOff.
  ///
  /// In en, this message translates to:
  /// **'The answer was cut off. Please try again.'**
  String get msgAnswerCutOff;

  /// No description provided for @msgMicrophoneAccessOffEnableSystem.
  ///
  /// In en, this message translates to:
  /// **'Microphone access is off. Enable it in system settings.'**
  String get msgMicrophoneAccessOffEnableSystem;

  /// No description provided for @msgRecordingAvailableOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Recording is not available on this device.'**
  String get msgRecordingAvailableOnDevice;

  /// No description provided for @msgCouldStartRecording.
  ///
  /// In en, this message translates to:
  /// **'Could not start recording.'**
  String get msgCouldStartRecording;

  /// No description provided for @msgCouldStopRecording.
  ///
  /// In en, this message translates to:
  /// **'Could not stop recording.'**
  String get msgCouldStopRecording;

  /// No description provided for @msgNoRecordingCaptured.
  ///
  /// In en, this message translates to:
  /// **'No recording was captured.'**
  String get msgNoRecordingCaptured;

  /// No description provided for @msgAudioFileMissingRecord.
  ///
  /// In en, this message translates to:
  /// **'Audio file is missing. Record again.'**
  String get msgAudioFileMissingRecord;

  /// No description provided for @msgNoSpeechDetected.
  ///
  /// In en, this message translates to:
  /// **'No speech was detected.'**
  String get msgNoSpeechDetected;

  /// No description provided for @msgRecordAudioPickFileFirst.
  ///
  /// In en, this message translates to:
  /// **'Record audio or pick a file first.'**
  String get msgRecordAudioPickFileFirst;

  /// No description provided for @msgAudioFileMissingRecordPick.
  ///
  /// In en, this message translates to:
  /// **'Audio file is missing. Record or pick again.'**
  String get msgAudioFileMissingRecordPick;

  /// No description provided for @msgEnterTextSpeak.
  ///
  /// In en, this message translates to:
  /// **'Enter text to speak.'**
  String get msgEnterTextSpeak;

  /// No description provided for @msgVoiceChatFailed.
  ///
  /// In en, this message translates to:
  /// **'Voice chat failed. Please try again.'**
  String get msgVoiceChatFailed;

  /// No description provided for @msgThereNoAudioPlayYet.
  ///
  /// In en, this message translates to:
  /// **'There is no audio to play yet.'**
  String get msgThereNoAudioPlayYet;

  /// No description provided for @msgLastAnswerCameWithoutAudio.
  ///
  /// In en, this message translates to:
  /// **'The last answer came without audio.'**
  String get msgLastAnswerCameWithoutAudio;

  /// No description provided for @msgPlaybackFailed.
  ///
  /// In en, this message translates to:
  /// **'Playback failed.'**
  String get msgPlaybackFailed;

  /// No description provided for @msgCouldntSubmitFeedback.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t submit feedback. Please try again.'**
  String get msgCouldntSubmitFeedback;

  /// No description provided for @msgQuestionCouldAnswered.
  ///
  /// In en, this message translates to:
  /// **'The question could not be answered. Please try again.'**
  String get msgQuestionCouldAnswered;

  /// No description provided for @msgCouldntLoadConversations.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load conversations.'**
  String get msgCouldntLoadConversations;

  /// No description provided for @msgCouldntOpenConversation.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open that conversation.'**
  String get msgCouldntOpenConversation;

  /// No description provided for @msgCouldntDeleteConversation.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t delete that conversation.'**
  String get msgCouldntDeleteConversation;

  /// No description provided for @msgChooseFileFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a file first.'**
  String get msgChooseFileFirst;

  /// No description provided for @msgChooseTwoDifferentLanguages.
  ///
  /// In en, this message translates to:
  /// **'Choose two different languages.'**
  String get msgChooseTwoDifferentLanguages;

  /// No description provided for @msgTranslationCouldStarted.
  ///
  /// In en, this message translates to:
  /// **'The translation could not be started. Please try again.'**
  String get msgTranslationCouldStarted;

  /// No description provided for @msgEnterTranslationNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a translation number.'**
  String get msgEnterTranslationNumber;

  /// No description provided for @msgCouldntRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t refresh the status. Please try again.'**
  String get msgCouldntRefreshStatus;

  /// No description provided for @msgStartTranslationFirst.
  ///
  /// In en, this message translates to:
  /// **'Start a translation first.'**
  String get msgStartTranslationFirst;

  /// No description provided for @msgTranslationFinishedYet.
  ///
  /// In en, this message translates to:
  /// **'The translation is not finished yet.'**
  String get msgTranslationFinishedYet;

  /// No description provided for @msgTranslationNumberValid.
  ///
  /// In en, this message translates to:
  /// **'The translation number is not valid.'**
  String get msgTranslationNumberValid;

  /// No description provided for @msgCouldntDownloadFile.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t download the file. Please try again.'**
  String get msgCouldntDownloadFile;

  /// No description provided for @msgEnterSomethingSearch.
  ///
  /// In en, this message translates to:
  /// **'Enter something to search for.'**
  String get msgEnterSomethingSearch;

  /// No description provided for @msgCouldntSearchRightNow.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t search right now. Please try again.'**
  String get msgCouldntSearchRightNow;

  /// No description provided for @msgEnterQuestionFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter a question first.'**
  String get msgEnterQuestionFirst;

  /// No description provided for @msgCouldntGenerateAnswer.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t generate an answer. Please try again.'**
  String get msgCouldntGenerateAnswer;

  /// No description provided for @msgHaveAccessProject.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to this project'**
  String get msgHaveAccessProject;

  /// No description provided for @msgProjectFound.
  ///
  /// In en, this message translates to:
  /// **'Project not found'**
  String get msgProjectFound;

  /// No description provided for @msgTooManyAttemptsLater.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get msgTooManyAttemptsLater;

  /// No description provided for @msgTranslationJobFound.
  ///
  /// In en, this message translates to:
  /// **'Translation job not found'**
  String get msgTranslationJobFound;

  /// No description provided for @msgAgentSessionFound.
  ///
  /// In en, this message translates to:
  /// **'Agent session not found'**
  String get msgAgentSessionFound;

  /// No description provided for @msgSpeechToTextFailed.
  ///
  /// In en, this message translates to:
  /// **'Speech-to-text failed. Please try again.'**
  String get msgSpeechToTextFailed;

  /// No description provided for @msgTextToSpeechFailed.
  ///
  /// In en, this message translates to:
  /// **'Text-to-speech failed. Please try again.'**
  String get msgTextToSpeechFailed;

  /// No description provided for @notAddedYet.
  ///
  /// In en, this message translates to:
  /// **'Ready to add'**
  String get notAddedYet;

  /// No description provided for @homeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your documents answer your questions'**
  String get homeHeadline;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
