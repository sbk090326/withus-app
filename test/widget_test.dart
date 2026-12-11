import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:withus_app/main.dart';

void main() {
  testWidgets('WithusApp renders 5-tab navigation shell', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: WithusApp()));
    await tester.pump();

    expect(find.text('동행'), findsOneWidget);
    expect(find.text('탐색'), findsOneWidget);
    expect(find.text('내 여행'), findsOneWidget);
    expect(find.text('채팅'), findsOneWidget);
    expect(find.text('마이'), findsOneWidget);
  });
}
