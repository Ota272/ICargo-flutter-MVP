import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('iCargo app renders home shell', (WidgetTester tester) async {
    await tester.pumpWidget(const ICargoApp());
    await tester.pump();

    expect(find.text('Cargo'), findsWidgets);
    expect(find.text('Главная'), findsOneWidget);
    expect(find.text('Заказы'), findsOneWidget);
  });
}
