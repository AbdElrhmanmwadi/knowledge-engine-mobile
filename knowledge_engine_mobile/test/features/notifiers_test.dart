import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
// ignore: implementation_imports
import 'package:file_picker/src/platform/file_picker_platform_interface.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:knowledge_engine_mobile/app.dart';
import 'package:knowledge_engine_mobile/core/config/constants.dart';
import 'package:knowledge_engine_mobile/core/network/dio_client.dart';
import 'package:knowledge_engine_mobile/core/onboarding/onboarding_provider.dart';
import 'package:knowledge_engine_mobile/core/theme/app_theme.dart';
import 'package:knowledge_engine_mobile/core/theme/theme_controller.dart';
import 'package:knowledge_engine_mobile/core/widgets/answer_text.dart';
import 'package:knowledge_engine_mobile/core/widgets/directional_icon.dart';
import 'package:knowledge_engine_mobile/features/agent/presentation/providers/agent_provider.dart';
import 'package:knowledge_engine_mobile/features/auth/presentation/pages/login_page.dart';
import 'package:knowledge_engine_mobile/features/auth/presentation/providers/auth_notifier.dart';
import 'package:knowledge_engine_mobile/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:knowledge_engine_mobile/features/files/presentation/pages/files_page.dart';
import 'package:knowledge_engine_mobile/features/files/presentation/providers/files_provider.dart';
import 'package:knowledge_engine_mobile/features/projects/presentation/pages/projects_page.dart';
import 'package:knowledge_engine_mobile/features/projects/presentation/providers/projects_notifier.dart';
import 'package:knowledge_engine_mobile/features/projects/presentation/providers/recent_projects_provider.dart';
import 'package:knowledge_engine_mobile/features/rag/data/repositories/search_repository.dart';
import 'package:knowledge_engine_mobile/features/translation/presentation/providers/translation_provider.dart';
import 'package:knowledge_engine_mobile/features/voice/presentation/pages/voice_page.dart';
import 'package:knowledge_engine_mobile/l10n/generated/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fakes.dart';

class SignedIn extends AuthNotifier {
  @override
  AuthStatus build() => AuthStatus.authenticated;
}

class OneFilePicker extends FilePickerPlatform {
  OneFilePicker(this.file);

  final File file;

  @override
  Future<FilePickerResult?> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    bool allowMultiple = false,
    bool withData = false,
    bool withReadStream = false,
    bool lockParentWindow = false,
    bool readSequential = false,
    bool cancelUploadOnWindowBlur = true,
  }) async =>
      
        FilePickerResult([
          PlatformFile(name: 'a.txt', path: file.path, size: file.lengthSync()),
        ]);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(ignoreAudioPlugins);

  late FakeAdapter adapter;
  late FutureOr<ResponseBody> Function(RequestOptions) reply;

  setUp(() {
    SharedPreferences.setMockInitialValues({
      'recent_projects': ['7', '8'],
    });
    FlutterSecureStorage.setMockInitialValues({});
    reply = (_) => jsonReply(200, <String, dynamic>{});
    adapter = FakeAdapter((options) => reply(options));
    DioClient().dio.httpClientAdapter = adapter;
  });

  ProviderContainer signedIn() {
    final container = ProviderContainer(
      overrides: [authNotifierProvider.overrideWith(SignedIn.new)],
    );
    addTearDown(container.dispose);
    return container;
  }

  Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 30));

  test('opening another chat stops the running answer for good', () async {
    final stream = StreamController<Uint8List>();
    void emit(String event, Object data) => stream.add(
          utf8.encode('event: $event\ndata: ${jsonEncode(data)}\n\n'),
        );
    reply = (options) => options.path.contains('/chat/')
        ? ResponseBody(stream.stream, 200, headers: {
            Headers.contentTypeHeader: ['text/event-stream'],
          })
        : jsonReply(200, {
            'session': {
              'session_id': 2,
              'project_id': 1,
              'title': 'other',
              'messages': [
                {'role': 'user', 'content': 'stored question'},
                {'role': 'assistant', 'content': 'stored answer'},
              ],
            },
          });

    final container = signedIn();
    final provider = agentNotifierProvider(1);
    container.listen(provider, (_, _) {});
    final notifier = container.read(provider.notifier)..updateInput('first');
    final sending = notifier.sendMessage();
    await settle();
    emit('meta', {'session_id': 1, 'sources': <dynamic>[]});
    emit('delta', {'text': 'partial'});
    await settle();
    expect(container.read(provider).value!.messages.last.content, 'partial');

    await notifier.openSession(2);
    if (!stream.isClosed) emit('delta', {'text': ' LATE'});
    await settle();
    unawaited(stream.close());
    await sending;

    final state = container.read(provider).value!;
    expect(state.errorMessage, isNull);
    expect(state.sessionId, 2);
    expect(state.isSending, isFalse);
    expect(state.messages.map((m) => m.content), [
      'stored question',
      'stored answer',
    ]);
  });

  test('an answer that stops early is reported, not shown as finished', () async {
    reply = (_) => ResponseBody.fromString(
      'event: meta\ndata: {"session_id":1,"sources":[]}\n\n'
      'event: delta\ndata: {"text":"about 144"}\n\n',
      200,
      headers: {
        Headers.contentTypeHeader: ['text/event-stream'],
      },
    );
    final container = signedIn();
    final provider = agentNotifierProvider(1);
    container.listen(provider, (_, _) {});
    final notifier = container.read(provider.notifier)..updateInput('How big?');
    await notifier.sendMessage();
    final state = container.read(provider).value!;
    expect(state.messages.last.content, 'about 144');
    expect(state.isSending, isFalse);
    expect(state.errorMessage, 'The answer was cut off. Please try again.');
  });

  test('a session rejected at start forgets recent projects', () async {
    FlutterSecureStorage.setMockInitialValues({
      for (final key in ['auth_access_token', 'auth_refresh_token']) key: 'old',
    });
    reply = (_) => jsonReply(401, {'detail': 'revoked'});
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.listen(authNotifierProvider, (_, _) {});
    await settle();
    expect(adapter.paths, isNotEmpty);
    expect(container.read(authNotifierProvider), AuthStatus.unauthenticated);
    expect(await container.read(recentProjectsProvider.future), isEmpty);
  });

  test('signing out forgets recent projects', () async {
    final container = signedIn();
    expect(await container.read(recentProjectsProvider.future), [7, 8]);
    await container.read(authNotifierProvider.notifier).logout();
    expect(container.read(authNotifierProvider), AuthStatus.unauthenticated);
    expect(await container.read(recentProjectsProvider.future), isEmpty);
  });

  test('a new project uses the id chosen by the server', () async {
    reply = (_) => jsonReply(201, {
          'signal': 'project_create_success',
          'project_id': 4242,
          'project_uuid': 'u',
        });
    final container = signedIn();
    await container.read(projectsNotifierProvider.future);
    final id =
        await container.read(projectsNotifierProvider.notifier).createProject();
    expect(id, 4242);
    expect(adapter.paths, ['/api/v1/projects']);
    expect(await container.read(recentProjectsProvider.future), [4242, 7, 8]);
  });

  test('overlap must be smaller than the chunk', () async {
    final folder = Directory.systemTemp.createTempSync();
    addTearDown(() => folder.deleteSync(recursive: true));
    final file = File('${folder.path}/a.txt')..writeAsStringSync('hello');
    FilePickerPlatform.instance = OneFilePicker(file);
    reply = (_) => jsonReply(200, {
          'signal': 'file_upload_success',
          'file_id': 'a.txt',
        });
    final container = signedIn();
    final provider = filesNotifierProvider(1);
    container.listen(provider, (_, _) {});
    await container.read(provider.future);
    final notifier = container.read(provider.notifier)
      ..updateChunkSize('200')
      ..updateOverlapSize('200');
    await notifier.selectFile();
    await notifier.uploadFile();
    expect(container.read(provider).value!.fileId, 'a.txt');
    await notifier.processFile();
    expect(
      container.read(provider).value!.overlapSizeError,
      contains('smaller'),
    );
    expect(adapter.paths, isNot(contains(ApiConstants.processFile(1))));
  });

  test('a question that got no answer returns to the input', () async {
    reply = (_) => jsonReply(500, {'detail': 'down'});
    final container = signedIn();
    final provider = agentNotifierProvider(1);
    container.listen(provider, (_, _) {});
    await container.read(provider.future);
    final notifier = container.read(provider.notifier)..updateInput('why?');
    await notifier.sendMessage();
    final state = container.read(provider).value!;
    expect(state.input, 'why?');
    expect(state.messages, isEmpty);
    expect(state.errorMessage, isNotNull);
  });

  test('adding a document continues from the step that failed', () async {
    final folder = Directory.systemTemp.createTempSync();
    addTearDown(() => folder.deleteSync(recursive: true));
    final file = File('${folder.path}/a.txt')..writeAsStringSync('hello');
    FilePickerPlatform.instance = OneFilePicker(file);
    var broken = true;
    reply = (options) {
      if (options.path == ApiConstants.processFile(1)) {
        return broken
            ? jsonReply(500, {'detail': 'down'})
            : jsonReply(200, {
                'signal': 'processing_success',
                'inserted_chunks': 3,
                'processed_files': 1,
              });
      }
      return jsonReply(200, {
        'signal': options.path.contains('/upload')
            ? 'file_upload_success'
            : 'index_push_success',
        'file_id': 'a.txt',
        'indexed_count': 3,
      });
    };
    final container = signedIn();
    final provider = filesNotifierProvider(1);
    container.listen(provider, (_, _) {});
    await container.read(provider.future);
    final notifier = container.read(provider.notifier);
    await notifier.selectFile();

    await notifier.addDocument();
    var state = container.read(provider).value!;
    expect(state.fileId, 'a.txt');
    expect(state.errorMessage, isNotNull);
    expect(state.indexResponse, isNull);
    final before = adapter.paths.length;

    broken = false;
    await notifier.addDocument();
    state = container.read(provider).value!;
    expect(state.errorMessage, isNull);
    expect(state.indexResponse, isNotNull);
    // Prepared and indexed, but not uploaded a second time.
    expect(adapter.paths.length - before, 2);
  });

  test('xlsx is not offered because the backend cannot read it', () {
    expect(SupportedFileTypes.isSupported('a.xlsx'), isFalse);
    expect(SupportedFileTypes.isSupported('A.PDF'), isTrue);
  });

  test('signing out does not recreate the router', () async {
    SharedPreferences.setMockInitialValues({'hasSeenOnboarding': true});
    final container = signedIn();
    await container.read(onboardingCompletedProvider.future);
    final router = container.read(routerProvider);
    await container.read(authNotifierProvider.notifier).logout();
    expect(identical(container.read(routerProvider), router), isTrue);
  });

  test('search results remember what was searched for', () async {
    reply = (_) => jsonReply(200, {
          'signal': 'vector_search_success',
          'search_result': <dynamic>[],
        });
    final response =
        await SearchRepository().search(projectId: 1, text: 'opening hours');
    expect(response.query, 'opening hours');
  });

  test('a new translation is followed until it finishes', () async {
    var checks = 0;
    reply = (options) {
      if (options.path.contains('/status/')) {
        checks++;
        return jsonReply(200, {
          'signal': 'translation_status_success',
          'job': {'job_id': '3', 'status': 'completed'},
        });
      }
      return jsonReply(202, {
        'signal': 'translation_job_created_success',
        'job_id': '3',
        'status': 'pending',
        'asset_id': '1',
        'source_lang': 'en',
        'target_lang': 'ar',
      });
    };
    final container = signedIn();
    final provider = translationNotifierProvider(1);
    container.listen(provider, (_, _) {});
    await container.read(provider.future);
    final notifier = container.read(provider.notifier)..updateFileId('a.txt');
    await notifier.createTranslationJob();
    await settle();
    final state = container.read(translationStateProvider(1));
    expect(state.creationError, isNull);
    expect(checks, 1);
    expect(state.jobStatusResponse?.job.status, 'completed');
    expect(state.autoRefreshEnabled, isFalse);
  });

  testWidgets('arrows are mirrored exactly once in Arabic', (tester) async {
    for (final (icon, flips) in [
      (Icons.arrow_back_rounded, 0), // Icon mirrors this one itself.
      (Icons.star_rounded, 1),
    ]) {
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.rtl,
        child: DirectionalIcon(icon),
      ));
      final own = find.descendant(
        of: find.byType(DirectionalIcon),
        matching: find.byWidgetPredicate(
          (w) => w is Transform && w.child is Icon,
        ),
      );
      expect(own, findsNWidgets(flips));
    }
  });

  test('a deleted conversation leaves the list', () async {
    reply = (options) => options.method == 'DELETE'
        ? jsonReply(200, {'signal': 'agent_session_deleted', 'session_id': 5})
        : jsonReply(200, {
            'signal': 'agent_sessions_success',
            'sessions': [
              {'session_id': 5, 'project_id': 1, 'title': 'five'},
              {'session_id': 4, 'project_id': 1, 'title': 'four'},
            ],
          });
    final container = signedIn();
    final provider = agentNotifierProvider(1);
    container.listen(provider, (_, _) {});
    await container.read(provider.future);
    final notifier = container.read(provider.notifier);
    await notifier.loadSessions();
    expect(container.read(agentStateProvider(1)).sessions, hasLength(2));
    await notifier.deleteSession(5);
    final state = container.read(agentStateProvider(1));
    expect(state.sessions.map((s) => s.sessionId), [4]);
    expect(state.sessionsError, isNull);
  });

  test('answers show styled text, not Markdown marks', () {
    final span = answerSpan(
      '## Hours\n* **Friday:** Closed\n- 2 * 3 stays\nplain',
      const TextStyle(),
    );
    expect(span.toPlainText(), 'Hours\n• Friday: Closed\n• 2 * 3 stays\nplain');
    final bold = <String>[];
    span.visitChildren((s) {
      if (s is TextSpan && s.style?.fontWeight == FontWeight.w700) {
        bold.add(s.text!.trim());
      }
      return true;
    });
    expect(bold.where((t) => t.isNotEmpty), ['Hours', 'Friday:']);
    expect(contentDirection('The clinic opens at 9'), TextDirection.ltr);
    expect(contentDirection('تفتح العيادة الساعة 9'), TextDirection.rtl);
  });

  testWidgets('swiping a project away asks before erasing it', (tester) async {
    tester.view.physicalSize = const Size(1080, 4000);
    addTearDown(tester.view.reset);
    final deletes = <String>[];
    reply = (options) {
      if (options.method == 'DELETE') deletes.add(options.path);
      return jsonReply(200, {'projects': <dynamic>[]});
    };
    await tester.pumpWidget(
      UncontrolledProviderScope(
          container: signedIn(),
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ProjectsPage(),
          ),
        ),
    );
    Future<void> settlePage() async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 300));
      }
    }

    await settlePage();
    final tile = find.byKey(const ValueKey('project_7'));
    for (final (button, expected) in [('Cancel', 0), ('Delete', 1)]) {
      await tester.drag(tile, const Offset(-900, 0));
      await settlePage();
      expect(find.text('Delete Project 7?'), findsOneWidget);
      expect(deletes.length, 0);
      await tester.tap(find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text(button),
      ));
      await settlePage();
      expect(deletes.length, expected);
    }
  });

  testWidgets('a failure further down the documents page is brought into view',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: FilesPage(projectId: 1),
          ),
        ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    final scroll = tester
        .widget<SingleChildScrollView>(find.byType(SingleChildScrollView).first)
        .controller!;
    scroll.jumpTo(scroll.position.maxScrollExtent);
    await tester.pump();
    final container =
        ProviderScope.containerOf(tester.element(find.byType(FilesPage)));
    await container.read(filesNotifierProvider(1).notifier).processFile();
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(scroll.offset, 0);
    expect(find.textContaining('Upload a file first'), findsWidgets);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });

  for (final (name, theme) in [
    ('light', AppTheme.lightTheme),
    ('dark', AppTheme.darkTheme),
  ]) {
    testWidgets('voice page text is readable in the $name theme', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
            child: MaterialApp(
              theme: theme(),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const VoicePage(projectId: 1),
            ),
          ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      // Dispose the page and let its providers' last timers run.
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('a theme change keeps the page and sign-out leads to login', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'hasSeenOnboarding': true});
    reply = (_) => jsonReply(200, {'projects': <dynamic>[]});
    final container = signedIn();
    await tester.pumpWidget(
      UncontrolledProviderScope(
          container: container,
          child: const KnowledgeEngineApp(),
        ),
    );
    Future<void> settlePage() async {
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 300));
      }
    }

    await settlePage();
    expect(find.byType(ProjectsPage), findsOneWidget);
    unawaited(container.read(routerProvider).push('/dashboard', extra: 7));
    await settlePage();
    expect(find.byType(DashboardPage), findsOneWidget);

    await container
        .read(themeModeProvider.notifier)
        .setTheme(ThemeMode.dark);
    await settlePage();
    expect(find.byType(DashboardPage), findsOneWidget);

    await container.read(authNotifierProvider.notifier).logout();
    await settlePage();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(DashboardPage), findsNothing);
  });
}
