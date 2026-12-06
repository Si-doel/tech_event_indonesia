import 'package:flutter_test/flutter_test.dart';

import 'package:tech_event_indonesia/main.dart';

void main() {
  test('SmartCatalogApp dapat dibuat', () {
    const app = SmartCatalogApp();
    expect(app, isA<SmartCatalogApp>());
  });
}
