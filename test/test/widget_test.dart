import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taxi_rim/main.dart';

void main() {
  testWidgets("L'application demarre sur l'ecran d'accueil", (tester) async {
    await tester.pumpWidget(const TaxiApp());
    expect(find.text('TAXI RIM'), findsOneWidget);

    // On retire l'app puis on laisse passer le minuteur du splash.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 3));
  });
}
