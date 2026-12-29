// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Voxora';

  @override
  String get error => 'خطأ';

  @override
  String get goToProjects => 'الانتقال إلى المشاريع';

  @override
  String routeNotFound(Object location) {
    return 'المسار غير موجود: $location';
  }

  @override
  String get language => 'اللغة';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'النظام';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get onboardingOrganizeTitle => 'نظّم المعرفة';

  @override
  String get onboardingOrganizeBody =>
      'أنشئ مساحات مشاريع للمستندات والأسئلة والترجمات والملاحظات الصوتية.';

  @override
  String get onboardingAskTitle => 'اسأل بسياق';

  @override
  String get onboardingAskBody =>
      'ارفع الملفات وفهرسها واحصل على إجابات مبنية على موادك.';

  @override
  String get onboardingFormatsTitle => 'اعمل عبر صيغ متعددة';

  @override
  String get onboardingFormatsBody =>
      'تنقل بين البحث والترجمة والصوت من مساحة عمل واحدة مركزة.';

  @override
  String get openProject => 'فتح المشروع';

  @override
  String get yourProjects => 'مشاريعك';

  @override
  String get noProjectsYet => 'لا توجد مشاريع بعد.';

  @override
  String get couldNotLoadProjects => 'تعذّر تحميل مشاريعك.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get projectId => 'رقم المشروع';

  @override
  String get projectIdHint => 'مثال: 42';

  @override
  String get clear => 'مسح';

  @override
  String couldNotDeleteProject(int id) {
    return 'تعذر حذف المشروع $id.';
  }

  @override
  String projectNumber(Object id) {
    return 'المشروع $id';
  }

  @override
  String deleteProjectConfirmTitle(Object id) {
    return 'حذف المشروع $id؟';
  }

  @override
  String get deleteProjectConfirmBody =>
      'ستُحذف ملفاته وفهرسه وإجاباته نهائيًا.';

  @override
  String get delete => 'حذف';

  @override
  String get documents => 'المستندات';

  @override
  String get stepUpload => 'الرفع';

  @override
  String get stepPrepare => 'قراءة النص وتقسيمه';

  @override
  String get stepIndex => 'جعله قابلًا للبحث';

  @override
  String get chooseFile => 'اختر ملفًا';

  @override
  String get selectFileToTranslate => 'اختر ملفًا للترجمة';

  @override
  String get noFilesInProject => 'لا توجد ملفات في هذا المشروع بعد.';

  @override
  String get couldNotLoadFiles => 'تعذّر تحميل ملفات هذا المشروع.';

  @override
  String get synthesize => 'إنشاء الصوت';

  @override
  String get pickAudioFile => 'اختر ملفًا صوتيًا';

  @override
  String get copy => 'نسخ';

  @override
  String secondsWithCount(Object s) {
    return '$s ثانية';
  }

  @override
  String get askPageTitle => 'اسأل وابحث';

  @override
  String get micAccessOff =>
      'إمكانية استخدام الميكروفون متوقفة. فعّلها في إعدادات النظام.';

  @override
  String get settings => 'الإعدادات';

  @override
  String get speechToText => 'تحويله إلى نص';

  @override
  String get textToSpeech => 'قراءة نص بصوت';

  @override
  String get transcript => 'النص';

  @override
  String get answerLabel => 'الإجابة';

  @override
  String get done => 'تم';

  @override
  String get recording => 'جارٍ التسجيل…';

  @override
  String get tapToRecord => 'اضغط للتسجيل';

  @override
  String get pressStopWhenDone => 'اضغط إيقاف عند الانتهاء';

  @override
  String get stop => 'إيقاف';

  @override
  String get send => 'إرسال';

  @override
  String get play => 'تشغيل';

  @override
  String get searchKnowledge => 'البحث في المستندات';

  @override
  String get searchQuery => 'عمّ تبحث؟';

  @override
  String get resultLimit => 'عدد النتائج';

  @override
  String rangeLimit(int min, int max) {
    return 'من $min إلى $max';
  }

  @override
  String get search => 'بحث';

  @override
  String get searching => 'جارٍ البحث…';

  @override
  String get askAi => 'اطرح سؤالًا';

  @override
  String get yourQuestion => 'سؤالك';

  @override
  String get thinking => 'جارٍ التفكير…';

  @override
  String get ask => 'اسأل';

  @override
  String get searchResultsTitle => 'النتائج';

  @override
  String get noMatchingChunks => 'لا توجد نتائج مطابقة.';

  @override
  String resultsForQuery(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة',
      many: '$count نتيجة',
      few: '$count نتائج',
      two: 'نتيجتان',
      one: 'نتيجة واحدة',
      zero: 'لا نتائج',
    );
    return '$_temp0 عن «$query»';
  }

  @override
  String get translationStatus => 'حالة الترجمة';

  @override
  String get advanced => 'خيارات متقدمة';

  @override
  String get sourceLanguage => 'الترجمة من';

  @override
  String get targetLanguage => 'الترجمة إلى';

  @override
  String get updateKnowledgeBase => 'تحديث قاعدة المعرفة';

  @override
  String get fullRebuild => 'إعادة بناء كاملة';

  @override
  String get fullRebuildSubtitle => 'يعيد بناء قاعدة المعرفة من الصفر (أبطأ).';

  @override
  String get creating => 'جارٍ الإنشاء…';

  @override
  String get checking => 'جارٍ التحقق…';

  @override
  String get refreshIntervalLabel => 'فاصل التحديث';

  @override
  String get keepUpdatingAutomatically => 'استمر بالتحديث تلقائيًا';

  @override
  String get prepareDocument => 'تحضير المستند';

  @override
  String get replacePreviousPreparation => 'استبدال التحضير السابق';

  @override
  String get replacePreviousSubtitle =>
      'استخدم هذا إذا قمت بإعادة رفع الملف أو تغييره.';

  @override
  String get chunkSize => 'حجم المقطع';

  @override
  String get overlapSize => 'تداخل المقاطع';

  @override
  String get loginTitle => 'مرحبًا بعودتك';

  @override
  String get loginSubtitle => 'سجّل الدخول للمتابعة إلى مشاريعك';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get password => 'كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signingIn => 'جارٍ تسجيل الدخول…';

  @override
  String get forgotPasswordQuestion => 'هل نسيت كلمة المرور؟';

  @override
  String get noAccountCreateOne => 'ليس لديك حساب؟ أنشئ حسابًا';

  @override
  String get registerTitle => 'إنشاء حساب';

  @override
  String get registerSubtitle => 'أنشئ حسابك في Voxora';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get creatingAccount => 'جارٍ إنشاء الحساب…';

  @override
  String get alreadyHaveAccountSignIn => 'لديك حساب بالفعل؟ سجّل الدخول';

  @override
  String get checkYourEmailTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String get checkYourEmailSubtitle => 'خطوة أخيرة لتفعيل حسابك';

  @override
  String checkYourEmailBody(Object email) {
    return 'أرسلنا رابط تفعيل إلى $email. افتحه لتفعيل حسابك ثم سجّل الدخول.';
  }

  @override
  String get backToSignIn => 'العودة إلى تسجيل الدخول';

  @override
  String get forgotPasswordTitle => 'نسيت كلمة المرور';

  @override
  String get forgotPasswordSubtitle =>
      'سنرسل لك رابطًا لإعادة تعيينها عبر البريد';

  @override
  String get sendResetLink => 'إرسال رابط إعادة التعيين';

  @override
  String get sending => 'جارٍ الإرسال…';

  @override
  String get resetEmailSentGeneric =>
      'إذا كان هناك حساب بهذا البريد الإلكتروني، فقد تم إرسال رابط إعادة تعيين كلمة المرور.';

  @override
  String resendInSeconds(Object s) {
    return 'إعادة الإرسال خلال $s ث';
  }

  @override
  String get resetPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get resetPasswordSubtitle => 'اختر كلمة مرور جديدة لحسابك';

  @override
  String get resetTokenLabel => 'رمز إعادة التعيين';

  @override
  String get resetTokenHint => 'الصق الرمز من رابط البريد الإلكتروني';

  @override
  String get resetTokenRequired =>
      'الصق رمز إعادة التعيين من البريد الإلكتروني';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get resetPasswordButton => 'إعادة تعيين كلمة المرور';

  @override
  String get resetting => 'جارٍ إعادة التعيين…';

  @override
  String get passwordChangedTitle => 'تم تغيير كلمة المرور';

  @override
  String get passwordChangedSubtitle => 'سجّل الدخول بكلمة المرور الجديدة';

  @override
  String get requestNewLink => 'اطلب رابطًا جديدًا';

  @override
  String get verifyEmailTitle => 'تأكيد البريد الإلكتروني';

  @override
  String get verifyEmailSubtitle => 'أكّد بريدك الإلكتروني لتفعيل حسابك';

  @override
  String get verificationTokenLabel => 'رمز التفعيل';

  @override
  String get verificationTokenHint => 'الصق الرمز من رابط البريد الإلكتروني';

  @override
  String get verificationTokenRequired =>
      'الصق رمز التفعيل من البريد الإلكتروني';

  @override
  String get verifyEmailButton => 'تأكيد البريد';

  @override
  String get verifying => 'جارٍ التحقق…';

  @override
  String get emailVerifiedTitle => 'تم تأكيد البريد';

  @override
  String get emailVerifiedSubtitle => 'حسابك جاهز — سجّل الدخول للمتابعة';

  @override
  String get authEmailRequired => 'أدخل بريدك الإلكتروني';

  @override
  String get authEmailInvalid => 'أدخل بريدًا إلكترونيًا صحيحًا';

  @override
  String get authPasswordRequired => 'أدخل كلمة المرور';

  @override
  String get authUsernameRequired => 'أدخل اسم المستخدم';

  @override
  String get authPasswordRule => 'يجب أن تكون كلمة المرور بين 8 و128 حرفًا';

  @override
  String get authErrorInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get authErrorEmailNotVerified =>
      'لم يتم تأكيد بريدك الإلكتروني بعد. تحقق من صندوق الوارد لرابط التفعيل.';

  @override
  String get authErrorGoogleAccount =>
      'هذا الحساب يستخدم تسجيل الدخول عبر Google. يرجى تسجيل الدخول باستخدام Google.';

  @override
  String get authErrorResetLinkExpired =>
      'انتهت صلاحية هذا الرابط. اطلب رابطًا جديدًا.';

  @override
  String get authErrorResetLinkInvalid =>
      'هذا الرابط غير صالح أو تم استخدامه من قبل. اطلب رابطًا جديدًا.';

  @override
  String get authErrorNetwork =>
      'تعذر الوصول إلى الخادم. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get authErrorGeneric => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get agentInputHint => 'اكتب سؤالك…';

  @override
  String get agentNewChat => 'محادثة جديدة';

  @override
  String get agentHistory => 'سجل المحادثات';

  @override
  String get agentNoSessions => 'لا توجد محادثات بعد';

  @override
  String get agentEmptyTitle => 'اسأل عن مستنداتك';

  @override
  String get agentEmptyBody => 'يجيب من مستندات مشروعك ويتذكر سياق المحادثة.';

  @override
  String a11yYouMessage(Object message) {
    return 'قلت: $message';
  }

  @override
  String a11yAssistantMessage(Object message) {
    return 'قال المساعد: $message';
  }

  @override
  String a11yAnswer(Object answer) {
    return 'الإجابة: $answer';
  }

  @override
  String get agentUntitledSession => 'محادثة بدون عنوان';

  @override
  String get agentDeleteSession => 'حذف المحادثة';

  @override
  String get agentDeleteSessionBody => 'سيتم حذف هذه المحادثة نهائيًا.';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get logoutConfirmBody =>
      'ستحتاج إلى تسجيل الدخول مرة أخرى للوصول إلى مشاريعك.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get feedbackPrompt => 'هل كانت هذه الإجابة مفيدة؟';

  @override
  String get feedbackThanks => 'شكرًا على ملاحظتك!';

  @override
  String get feedbackHelpful => 'مفيدة';

  @override
  String get feedbackNotHelpful => 'غير مفيدة';

  @override
  String get feedbackCommentHint => 'ما الخطأ في الإجابة؟ (اختياري)';

  @override
  String get newProject => 'مشروع جديد';

  @override
  String get continueWithGoogle => 'المتابعة باستخدام Google';

  @override
  String get googleSignInFailed =>
      'تعذّر تسجيل الدخول عبر Google. حاول مرة أخرى.';

  @override
  String get activityLog => 'ما حدث في هذه الصفحة';

  @override
  String get addAnotherDocument => 'إضافة مستند آخر';

  @override
  String get addDocument => 'إضافة مستند';

  @override
  String get addDocumentHint => 'اختر ملفًا ونجهّزه لتسأل عنه.';

  @override
  String get addToProject => 'إضافة إلى المشروع';

  @override
  String get adding => 'جارٍ الإضافة…';

  @override
  String get appearance => 'المظهر';

  @override
  String get askAiHint =>
      'سؤال واحد وإجابة واحدة. للأسئلة المتتابعة استخدم المحادثة.';

  @override
  String get askByVoice => 'اسأل بصوتك';

  @override
  String get askByVoiceHint =>
      'سجّل سؤالًا أو اختر ملفًا صوتيًا، ثم احصل على إجابة أو على نص الكلام.';

  @override
  String get backToProjects => 'العودة إلى المشاريع';

  @override
  String get change => 'تغيير';

  @override
  String get chatNeedsDocuments => 'أضف مستندًا أولًا';

  @override
  String get chatNeedsDocumentsBody =>
      'الإجابات تأتي من مستندات هذا المشروع، ولا توجد فيه مستندات بعد.';

  @override
  String get continueAdding => 'متابعة';

  @override
  String get copied => 'تم النسخ';

  @override
  String createdOn(String date) {
    return 'أُنشئ في $date';
  }

  @override
  String get creatingAudio => 'جارٍ إنشاء الصوت…';

  @override
  String get defaultsWork => 'الإعدادات المعتادة تناسب معظم المستندات.';

  @override
  String get deleting => 'جارٍ الحذف…';

  @override
  String get documentReady => 'المستند جاهز، ويمكنك السؤال عنه الآن.';

  @override
  String get download => 'تنزيل';

  @override
  String get downloading => 'جارٍ التنزيل…';

  @override
  String get findTranslation => 'البحث عن ترجمة سابقة';

  @override
  String get getVoiceAnswer => 'احصل على إجابة صوتية';

  @override
  String get hideTranslation => 'إخفاء هذه الترجمة';

  @override
  String get languageAr => 'العربية';

  @override
  String get languageDe => 'الألمانية';

  @override
  String get languageEn => 'الإنجليزية';

  @override
  String get languageEs => 'الإسبانية';

  @override
  String get languageFr => 'الفرنسية';

  @override
  String get languageJa => 'اليابانية';

  @override
  String get languageKo => 'الكورية';

  @override
  String get languagePt => 'البرتغالية';

  @override
  String get languageRu => 'الروسية';

  @override
  String get languageZh => 'الصينية';

  @override
  String lastUpdated(String time) {
    return 'آخر تحديث $time';
  }

  @override
  String get listenToAnswer => 'استمع إلى الإجابة';

  @override
  String get modeAnswer => 'إجابة';

  @override
  String get modePassages => 'مقاطع من المستندات';

  @override
  String moreActionsFor(Object id) {
    return 'إجراءات أخرى للمشروع $id';
  }

  @override
  String get navAsk => 'اسأل';

  @override
  String get navChat => 'المحادثة';

  @override
  String get navTranslate => 'الترجمة';

  @override
  String get navVoice => 'الصوت';

  @override
  String get noAnswer => 'لم تصل إجابة. جرّب صياغة السؤال بطريقة أخرى.';

  @override
  String get noProjectsHint =>
      'يجمع المشروع مستنداتك والأسئلة التي تطرحها عنها.';

  @override
  String get openByNumber => 'فتح برقم المشروع';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get options => 'خيارات';

  @override
  String pageNumber(String page) {
    return 'الصفحة $page';
  }

  @override
  String percent(int value) {
    return '$value%';
  }

  @override
  String projectDeleted(Object id) {
    return 'تم حذف المشروع $id';
  }

  @override
  String get projectFiles => 'ملفات هذا المشروع';

  @override
  String get recordingReady => 'التسجيل جاهز';

  @override
  String get refresh => 'تحديث';

  @override
  String get runOneStep => 'إعادة خطوة واحدة';

  @override
  String get searchKnowledgeHint => 'اعثر على أجزاء مستنداتك التي تطابق عبارة.';

  @override
  String sectionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مقطع',
      many: '$count مقطعًا',
      few: '$count مقاطع',
      two: 'مقطعان',
      one: 'مقطع واحد',
      zero: 'لا مقاطع',
    );
    return '$_temp0';
  }

  @override
  String get sentToModel => 'ما أُرسل إلى النموذج';

  @override
  String get showLess => 'عرض أقل';

  @override
  String get showMore => 'عرض المزيد';

  @override
  String get showStatus => 'عرض الحالة';

  @override
  String sizeBytes(String size) {
    return '$size بايت';
  }

  @override
  String sizeKilobytes(String size) {
    return '$size ك.ب';
  }

  @override
  String sizeMegabytes(String size) {
    return '$size م.ب';
  }

  @override
  String sourceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مصدر',
      many: '$count مصدرًا',
      few: '$count مصادر',
      two: 'مصدران',
      one: 'مصدر واحد',
      zero: 'لا مصادر',
    );
    return '$_temp0';
  }

  @override
  String get sourcesToUse => 'عدد المصادر المستخدمة';

  @override
  String get spokenLanguage => 'لغة الكلام';

  @override
  String get spokenLanguageHint =>
      'رمز من حرفين مثل ar أو en. اتركه فارغًا للتعرف تلقائيًا.';

  @override
  String get startingTranslation => 'جارٍ البدء…';

  @override
  String get statusCompleted => 'مكتملة';

  @override
  String get statusFailed => 'فشلت';

  @override
  String get statusPending => 'بالانتظار';

  @override
  String get statusProcessing => 'قيد التنفيذ';

  @override
  String stepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get supportedFiles => 'PDF أو DOCX أو TXT أو Markdown أو CSV أو HTML';

  @override
  String get technicalDetails => 'تفاصيل تقنية';

  @override
  String get textToRead => 'النص المراد قراءته';

  @override
  String get textToSpeechHint => 'اكتب نصًا واستمع إليه.';

  @override
  String get transcribing => 'جارٍ تحويل الكلام إلى نص…';

  @override
  String get translate => 'ترجم';

  @override
  String get translateFile => 'ترجمة ملف';

  @override
  String get translateFileHint =>
      'اختر أحد ملفات المشروع واحصل على نسخة مترجمة.';

  @override
  String get translationFailed => 'تعذّر إكمال الترجمة. حاول مرة أخرى.';

  @override
  String translationNumber(Object number) {
    return 'رقم الترجمة: $number';
  }

  @override
  String get translationNumberLabel => 'رقم الترجمة';

  @override
  String get translationRunning =>
      'يمكنك متابعة استخدام التطبيق في هذه الأثناء.';

  @override
  String get translationSaved => 'تم حفظ الترجمة';

  @override
  String get uploadOnly => 'رفع فقط (للترجمة)';

  @override
  String msgSegmentSizeRange(String min, String max) {
    return 'يجب أن يكون حجم المقطع بين $min و$max.';
  }

  @override
  String msgSegmentOverlapRange(String min, String max) {
    return 'يجب أن يكون تداخل المقاطع بين $min و$max.';
  }

  @override
  String msgNumberRange(String min, String max) {
    return 'يجب أن يكون العدد بين $min و$max.';
  }

  @override
  String msgSelected(String name) {
    return 'تم اختيار $name';
  }

  @override
  String msgUploading(String name) {
    return 'جارٍ رفع $name';
  }

  @override
  String msgUploaded(String name) {
    return 'تم رفع $name';
  }

  @override
  String msgPrepared(String count) {
    return 'تم تحضير المستند، عدد المقاطع: $count';
  }

  @override
  String get msgServerReturnedEmptyAudioResponse =>
      'وصل رد صوتي فارغ من الخادم.';

  @override
  String get msgSegmentOverlapSmallerThanSegment =>
      'يجب أن يكون تداخل المقاطع أصغر من حجم المقطع.';

  @override
  String get msgFileCannotReadOnDevice =>
      'لا يمكن قراءة هذا الملف على هذا الجهاز. اختر ملفًا آخر.';

  @override
  String get msgFileTypeSupported => 'نوع الملف غير مدعوم.';

  @override
  String get msgFileListCouldOpened => 'تعذّر فتح قائمة الملفات.';

  @override
  String get msgChooseFileBeforeUploading => 'اختر ملفًا قبل الرفع.';

  @override
  String get msgUploadFailed => 'فشل الرفع. حاول مرة أخرى.';

  @override
  String get msgUploadFileFirst => 'ارفع ملفًا أولًا.';

  @override
  String get msgPreparingDocument => 'جارٍ تحضير المستند';

  @override
  String get msgDocumentCouldPrepared => 'تعذّر تحضير المستند. حاول مرة أخرى.';

  @override
  String get msgPrepareDocumentFirst => 'حضّر المستند أولًا.';

  @override
  String get msgUpdatingKnowledgeBase => 'جارٍ تحديث قاعدة المعرفة';

  @override
  String get msgDocumentReady => 'المستند جاهز';

  @override
  String get msgCouldntUpdateKnowledgeBase =>
      'تعذّر تحديث قاعدة المعرفة. حاول مرة أخرى.';

  @override
  String get msgSegmentSizeNumber => 'يجب أن يكون حجم المقطع رقمًا.';

  @override
  String get msgSegmentOverlapNumber => 'يجب أن يكون تداخل المقاطع رقمًا.';

  @override
  String get msgCorrectSegmentSettings =>
      'صحّح إعدادات المقاطع وحاول مرة أخرى.';

  @override
  String get msgEnterProjectNumber => 'أدخل رقم المشروع.';

  @override
  String get msgProjectNumber1More => 'يجب أن يكون رقم المشروع 1 أو أكثر.';

  @override
  String get msgCouldntCreateProject => 'تعذّر إنشاء المشروع. حاول مرة أخرى.';

  @override
  String get msgCouldntSaveProjectRecents =>
      'تعذّر حفظ المشروع في قائمة المشاريع الأخيرة. حاول مرة أخرى.';

  @override
  String get msgCouldntDeleteProject => 'تعذّر حذف المشروع. حاول مرة أخرى.';

  @override
  String get msgSomethingWentWrong => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get msgCouldntReachServerCheckYour =>
      'تعذّر الوصول إلى الخادم. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get msgRequestTookTooLong =>
      'استغرق الطلب وقتًا طويلًا. حاول مرة أخرى.';

  @override
  String get msgReceivedUnexpectedResponse =>
      'وصل رد غير متوقع. حاول مرة أخرى.';

  @override
  String get msgRequestLooksInvalidCheck =>
      'الطلب غير صحيح. راجعه وحاول مرة أخرى.';

  @override
  String get msgDontHavePermission => 'ليست لديك صلاحية لهذا الإجراء.';

  @override
  String get msgCouldntFindWhatRequested => 'لم نعثر على ما طلبته.';

  @override
  String get msgServerErrorMoment => 'خطأ في الخادم. حاول مرة أخرى بعد قليل.';

  @override
  String get msgAiLimit =>
      'وصلت خدمة الذكاء الاصطناعي إلى حد الاستخدام. حاول لاحقًا.';

  @override
  String get msgAiDown => 'خدمة الذكاء الاصطناعي غير متاحة الآن. حاول لاحقًا.';

  @override
  String get msgNoTextInFile => 'لم نتمكن من قراءة أي نص في هذا الملف.';

  @override
  String get msgAnswerCutOff => 'انقطعت الإجابة قبل أن تكتمل. حاول مرة أخرى.';

  @override
  String get msgMicrophoneAccessOffEnableSystem =>
      'إمكانية استخدام الميكروفون متوقفة. فعّلها في إعدادات النظام.';

  @override
  String get msgRecordingAvailableOnDevice =>
      'التسجيل غير متاح على هذا الجهاز.';

  @override
  String get msgCouldStartRecording => 'تعذّر بدء التسجيل.';

  @override
  String get msgCouldStopRecording => 'تعذّر إيقاف التسجيل.';

  @override
  String get msgNoRecordingCaptured => 'لم يُسجَّل أي صوت.';

  @override
  String get msgAudioFileMissingRecord =>
      'الملف الصوتي غير موجود. سجّل مرة أخرى.';

  @override
  String get msgNoSpeechDetected => 'لم يُسمع أي كلام.';

  @override
  String get msgRecordAudioPickFileFirst => 'سجّل صوتًا أو اختر ملفًا أولًا.';

  @override
  String get msgAudioFileMissingRecordPick =>
      'الملف الصوتي غير موجود. سجّل أو اختر ملفًا مرة أخرى.';

  @override
  String get msgEnterTextSpeak => 'أدخل النص المراد قراءته.';

  @override
  String get msgVoiceChatFailed =>
      'تعذّر الحصول على إجابة صوتية. حاول مرة أخرى.';

  @override
  String get msgThereNoAudioPlayYet => 'لا يوجد صوت لتشغيله بعد.';

  @override
  String get msgLastAnswerCameWithoutAudio => 'وصلت الإجابة الأخيرة بدون صوت.';

  @override
  String get msgPlaybackFailed => 'تعذّر تشغيل الصوت.';

  @override
  String get msgCouldntSubmitFeedback => 'تعذّر إرسال ملاحظتك. حاول مرة أخرى.';

  @override
  String get msgQuestionCouldAnswered =>
      'تعذّرت الإجابة عن السؤال. حاول مرة أخرى.';

  @override
  String get msgCouldntLoadConversations => 'تعذّر تحميل المحادثات.';

  @override
  String get msgCouldntOpenConversation => 'تعذّر فتح المحادثة.';

  @override
  String get msgCouldntDeleteConversation => 'تعذّر حذف المحادثة.';

  @override
  String get msgChooseFileFirst => 'اختر ملفًا أولًا.';

  @override
  String get msgChooseTwoDifferentLanguages => 'اختر لغتين مختلفتين.';

  @override
  String get msgTranslationCouldStarted => 'تعذّر بدء الترجمة. حاول مرة أخرى.';

  @override
  String get msgEnterTranslationNumber => 'أدخل رقم الترجمة.';

  @override
  String get msgCouldntRefreshStatus => 'تعذّر تحديث الحالة. حاول مرة أخرى.';

  @override
  String get msgStartTranslationFirst => 'ابدأ ترجمة أولًا.';

  @override
  String get msgTranslationFinishedYet => 'لم تكتمل الترجمة بعد.';

  @override
  String get msgTranslationNumberValid => 'رقم الترجمة غير صحيح.';

  @override
  String get msgCouldntDownloadFile => 'تعذّر تنزيل الملف. حاول مرة أخرى.';

  @override
  String get msgEnterSomethingSearch => 'أدخل ما تبحث عنه.';

  @override
  String get msgCouldntSearchRightNow => 'تعذّر البحث الآن. حاول مرة أخرى.';

  @override
  String get msgEnterQuestionFirst => 'أدخل سؤالًا أولًا.';

  @override
  String get msgCouldntGenerateAnswer => 'تعذّر إنشاء إجابة. حاول مرة أخرى.';

  @override
  String get msgHaveAccessProject => 'لا يمكنك الوصول إلى هذا المشروع';

  @override
  String get msgProjectFound => 'المشروع غير موجود';

  @override
  String get msgTooManyAttemptsLater => 'محاولات كثيرة. حاول مرة أخرى لاحقًا.';

  @override
  String get msgTranslationJobFound => 'الترجمة غير موجودة';

  @override
  String get msgAgentSessionFound => 'المحادثة غير موجودة';

  @override
  String get msgSpeechToTextFailed =>
      'تعذّر تحويل الكلام إلى نص. حاول مرة أخرى.';

  @override
  String get msgTextToSpeechFailed => 'تعذّر إنشاء الصوت. حاول مرة أخرى.';

  @override
  String get notAddedYet => 'جاهز للإضافة';

  @override
  String get homeHeadline => 'مستنداتك تجيب عن أسئلتك';
}
