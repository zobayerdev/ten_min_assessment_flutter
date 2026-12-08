import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:notice_101/core/storage/local_storage_service.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_api.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_provider.dart';
import 'package:notice_101/main.dart';

void main() {
  testWidgets('Notice101App loads notices smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();

    final prefs = await SharedPreferences.getInstance();
    final storage = LocalStorageService(prefs);
    final mockApi = MockNoticeApi(storage)
      ..simulatedLatency = Duration.zero;
    final repository = NoticeRepositoryImpl(mockApi);

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        child: ProviderScope(
          overrides: [
            noticeRepositoryProvider.overrideWithValue(repository),
          ],
          child: const Notice101App(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Class rescheduled'), findsOneWidget);
  });
}
