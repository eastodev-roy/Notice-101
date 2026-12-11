import 'dart:convert';
import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/core/constants/app_constants.dart';
import 'package:notice_101/core/di/dependency_injection.dart';
import 'package:notice_101/core/providers/debug_settings_provider.dart';
import 'package:notice_101/core/providers/theme_provider.dart';
import 'package:notice_101/core/services/api_service.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_datasource.dart';
import 'package:notice_101/features/notices/data/datasources/notice_mock_api.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_loading.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/test_fakes.dart';

class _MemoryAssetLoader extends AssetLoader {
  const _MemoryAssetLoader(this.translations);

  final Map<String, Map<String, dynamic>> translations;

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return translations[locale.languageCode];
  }
}

late Map<String, Map<String, dynamic>> _loadedTranslations;

Future<({ProviderContainer container, FakeConnectivityChecker connectivity})>
_pumpNoticeApp(
  WidgetTester tester, {
  bool isOnline = true,
  Duration getDelay = Duration.zero,
  Duration postDelay = Duration.zero,
  Locale startLocale = const Locale('en'),
}) async {
  SharedPreferences.setMockInitialValues({});
  await EasyLocalization.ensureInitialized();
  final storage = await createTestStorage();
  final connectivity = FakeConnectivityChecker(isOnline: isOnline);
  final local = NoticeLocalDataSource(
    storageService: storage,
    assetBundle: FileAssetBundle(),
  );

  late ProviderContainer container;
  final adapter = NoticeMockHttpAdapter(
    localDataSource: local,
    connectivityChecker: connectivity,
    getDelay: getDelay,
    postDelay: postDelay,
    consumeFailNextLoad: () => container
        .read(debugSettingsControllerProvider.notifier)
        .consumeFailNextLoad(),
    consumeFailNextSave: () => container
        .read(debugSettingsControllerProvider.notifier)
        .consumeFailNextSave(),
    isSimulateEmpty: () =>
        container.read(debugSettingsControllerProvider).simulateEmptyResponse,
  );
  final repo = NoticeRepositoryImpl(
    apiService: ApiService(adapter: adapter),
    localDataSource: local,
    mockApiAdapter: adapter,
  );

  container = ProviderContainer(
    overrides: [
      storageServiceProvider.overrideWithValue(storage),
      connectivityCheckerProvider.overrideWithValue(connectivity),
      noticeLocalDataSourceProvider.overrideWithValue(local),
      noticeMockHttpAdapterProvider.overrideWithValue(adapter),
      noticeRepositoryProvider.overrideWithValue(repo),
    ],
  );

  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: AppConstants.supportedLocales,
      path: AppConstants.translationsPath,
      fallbackLocale: AppConstants.englishLocale,
      startLocale: startLocale,
      assetLoader: _MemoryAssetLoader(_loadedTranslations),
      child: UncontrolledProviderScope(
        container: container,
        child: const Notice101App(useGoogleFonts: false),
      ),
    ),
  );
  await tester.pump();
  return (container: container, connectivity: connectivity);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    _loadedTranslations = {
      'en':
          jsonDecode(File('assets/translations/en.json').readAsStringSync())
              as Map<String, dynamic>,
      'bn':
          jsonDecode(File('assets/translations/bn.json').readAsStringSync())
              as Map<String, dynamic>,
    };
  });

  group('NoticeScreen Widget Tests', () {
    testWidgets(
      'shows loading skeleton during 5-second delay then renders notices',
      (tester) async {
        final harness = await _pumpNoticeApp(
          tester,
          getDelay: const Duration(seconds: 5),
        );
        addTearDown(harness.container.dispose);

        // Still loading at 2 seconds
        await tester.pump(const Duration(seconds: 2));
        expect(find.byType(NoticeLoading), findsOneWidget);
        expect(find.byType(ChoiceChip), findsNothing);
        expect(find.text('Mark all read'), findsNothing);

        // Completes after 5 seconds total
        await tester.pump(const Duration(seconds: 4));
        await tester.pumpAndSettle();

        expect(find.byType(NoticeLoading), findsNothing);
        expect(find.text('Class rescheduled'), findsOneWidget);
        expect(find.text('7 unread'), findsOneWidget);
        expect(find.text('New'), findsWidgets);
      },
    );

    testWidgets(
      'expands notice in place, marks read optimistically, and shows attachment chip',
      (tester) async {
        final harness = await _pumpNoticeApp(tester);
        addTearDown(harness.container.dispose);
        await tester.pumpAndSettle();

        await tester.tap(find.text('Class rescheduled'));
        await tester.pumpAndSettle();

        expect(
          find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
          findsOneWidget,
        );
        expect(find.text('6 unread'), findsOneWidget);

        // Scroll to Exam routine published (has attachment) and expand
        await tester.scrollUntilVisible(
          find.text('Exam routine published'),
          200,
        );
        await tester.tap(find.text('Exam routine published'));
        await tester.pumpAndSettle();
        expect(find.text('exam-routine-2026.pdf'), findsOneWidget);
      },
    );

    testWidgets(
      'shows rollback snackbar on failed save and restores unread badge',
      (tester) async {
        final harness = await _pumpNoticeApp(tester);
        addTearDown(harness.container.dispose);
        await tester.pumpAndSettle();

        harness.container
            .read(debugSettingsControllerProvider.notifier)
            .setFailNextSaveOnce(true);

        await tester.tap(find.text('Class rescheduled'));
        await tester.pumpAndSettle();

        expect(find.text("Couldn't mark as read"), findsOneWidget);
        expect(find.text('RETRY'), findsOneWidget);
        expect(find.text('7 unread'), findsOneWidget);
      },
    );

    testWidgets('shows unread empty state when all notices are marked read', (
      tester,
    ) async {
      final harness = await _pumpNoticeApp(tester);
      addTearDown(harness.container.dispose);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Mark all read'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();

      expect(find.text("You're all caught up!"), findsOneWidget);
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Unread'), findsOneWidget);
    });

    testWidgets('shows empty state when simulated empty response is enabled', (
      tester,
    ) async {
      final harness = await _pumpNoticeApp(tester);
      harness.container
          .read(debugSettingsControllerProvider.notifier)
          .setSimulateEmptyResponse(true);
      await tester.pumpAndSettle();

      expect(find.text('No notices yet'), findsOneWidget);
      expect(find.byType(ChoiceChip), findsNothing);
      expect(find.text('Mark all read'), findsNothing);
      expect(
        find.text('New notices from your school show up here'),
        findsOneWidget,
      );
      harness.container.dispose();
    });

    testWidgets(
      'shows offline error state and Retry succeeds after reconnecting',
      (tester) async {
        final harness = await _pumpNoticeApp(tester, isOnline: false);
        addTearDown(harness.container.dispose);
        await tester.pumpAndSettle();

        expect(find.text("Couldn't load notices"), findsOneWidget);
        expect(find.byType(ChoiceChip), findsNothing);
        expect(find.text('Mark all read'), findsNothing);
        expect(
          find.text('Check your connection and try again.'),
          findsOneWidget,
        );

        harness.connectivity.setOnline(true);
        await tester.tap(find.text('Retry'));
        await tester.pumpAndSettle();

        expect(find.text('Class rescheduled'), findsOneWidget);
      },
    );

    testWidgets('renders Bangla localization and toggles dark theme cleanly', (
      tester,
    ) async {
      final harness = await _pumpNoticeApp(
        tester,
        startLocale: const Locale('bn'),
      );
      addTearDown(harness.container.dispose);
      await tester.pumpAndSettle();

      expect(find.text('নোটিশ বোর্ড'), findsOneWidget);
      expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);
      expect(find.text('সবগুলো পঠিত করুন'), findsOneWidget);

      await harness.container
          .read(themeModeControllerProvider.notifier)
          .setThemeMode(ThemeMode.dark);
      await tester.pumpAndSettle();

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.themeMode, ThemeMode.dark);
    });

    testWidgets('Bengali notices are readable at 200% on a 360x640 screen', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(360, 640);
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final harness = await _pumpNoticeApp(
        tester,
        startLocale: const Locale('bn'),
      );
      addTearDown(harness.container.dispose);
      await tester.pumpAndSettle();
      final title = find.text('ক্লাসের সময় পরিবর্তন');
      await tester.scrollUntilVisible(title, 160);
      expect(title, findsOneWidget);
      expect(MediaQuery.textScalerOf(tester.element(title)).scale(16), 32);
      await tester.ensureVisible(title);
      await tester.pumpAndSettle();
      expect(title.hitTestable(), findsOneWidget);
      await tester.tap(title);
      await tester.pumpAndSettle();
      final body = find.textContaining('৫টায়');
      await tester.ensureVisible(body);
      await tester.pumpAndSettle();
      expect(body.hitTestable(), findsOneWidget);
    });

    testWidgets('pull to refresh reloads notices from the empty state', (
      tester,
    ) async {
      final harness = await _pumpNoticeApp(tester);
      addTearDown(harness.container.dispose);
      final debug = harness.container.read(
        debugSettingsControllerProvider.notifier,
      );
      debug.setSimulateEmptyResponse(true);
      await tester.pumpAndSettle();
      expect(find.text('No notices yet'), findsOneWidget);

      debug.setSimulateEmptyResponse(false);
      await tester.drag(find.text('No notices yet'), const Offset(0, 500));
      await tester.pumpAndSettle();
      expect(find.text('Class rescheduled'), findsOneWidget);
      expect(find.text('7 unread'), findsOneWidget);
    });

    testWidgets('bulk save snackbar Retry saves after rollback', (
      tester,
    ) async {
      final harness = await _pumpNoticeApp(tester);
      addTearDown(harness.container.dispose);
      await tester.pumpAndSettle();
      harness.container
          .read(debugSettingsControllerProvider.notifier)
          .setFailNextSaveOnce(true);

      await tester.tap(find.text('Mark all read'));
      await tester.pumpAndSettle();
      expect(find.text("Couldn't mark all as read"), findsOneWidget);
      expect(find.text('7 unread'), findsOneWidget);

      await tester.tap(find.text('RETRY'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();
      expect(find.text("You're all caught up!"), findsOneWidget);
    });
  });
}
