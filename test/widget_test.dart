import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:withus_app/core/network/api_client.dart';
import 'package:withus_app/features/companion/companion_repository.dart';
import 'package:withus_app/main.dart';

class _MemoryTokenStorage extends TokenStorage {
  _MemoryTokenStorage() : super(const FlutterSecureStorage());

  @override
  Future<String?> getAccessToken() async => null;

  @override
  Future<String?> getRefreshToken() async => null;

  @override
  Future<void> clear() async {}
}

class _FakeCompanionRepository extends CompanionRepository {
  _FakeCompanionRepository()
      : super(ApiClient(baseUrl: 'http://localhost', tokenStorage: _MemoryTokenStorage()));

  @override
  Future<List<CompanionItem>> list({String? keyword}) async => [];
}

void main() {
  testWidgets('WithusApp renders 5-tab navigation shell', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tokenStorageProvider.overrideWithValue(_MemoryTokenStorage()),
          companionRepositoryProvider.overrideWithValue(_FakeCompanionRepository()),
        ],
        child: const WithusApp(),
      ),
    );
    await tester.pump();

    expect(find.text('동행'), findsOneWidget);
    expect(find.text('탐색'), findsOneWidget);
    expect(find.text('내 여행'), findsOneWidget);
    expect(find.text('채팅'), findsOneWidget);
    expect(find.text('마이'), findsOneWidget);
  });
}
