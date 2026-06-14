import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:lifelevel/main.dart';
import 'package:lifelevel/services/storage_service.dart';

void main() {
  testWidgets('LifeLevel uygulaması açılır', (WidgetTester tester) async {
    // Test ortamında SharedPreferences mock'lanır
    SharedPreferences.setMockInitialValues({});
    final storage = StorageService();
    await storage.init();

    await tester.pumpWidget(LifeLevelApp(storage: storage));
    await tester.pumpAndSettle();

    // Ana sayfa karşılama metni görünür olmalı
    expect(find.textContaining('Merhaba'), findsOneWidget);
    expect(find.textContaining('Bugünkü hedeflerin'), findsOneWidget);
  });
}
