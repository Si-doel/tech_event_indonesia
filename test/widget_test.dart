import 'package:flutter_test/flutter_test.dart';

import 'package:tech_event_indonesia/main.dart';

void main() {
  test('TechEventApp dapat dibuat', () {
    const app = TechEventApp();
    expect(app, isA<TechEventApp>());
  });
}
