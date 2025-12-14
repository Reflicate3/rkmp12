// This is a basic Flutter widget test.


import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice7/app.dart';
import 'package:practice7/main.dart';

void main() {
  testWidgets('Приложение открывается без ошибок', (tester) async {
    WidgetsFlutterBinding.ensureInitialized();
    await setupDI();

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
