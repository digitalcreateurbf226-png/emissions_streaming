import 'package:flutter_test/flutter_test.dart';

import 'package:emissions_streaming/main.dart';

void main() {
  testWidgets('L’application affiche la page d’accueil', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const EmissionsStreamingApp());

    expect(find.text('Émissions de streaming'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);
    expect(find.text('Recherche'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
  });
}
