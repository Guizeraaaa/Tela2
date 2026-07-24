import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tela2/main.dart';

void main() {
  testWidgets('exibe a tela de configurações conforme o layout', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Tela2App());

    expect(find.text('Configurações'), findsNWidgets(2));
    expect(find.text('Perfil'), findsOneWidget);
    expect(find.byIcon(Icons.settings), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);

    final appBar = tester.widget<AppBar>(find.byType(AppBar));
    expect(appBar.backgroundColor, const Color(0xFF146C43));
    expect(appBar.foregroundColor, Colors.white);
    expect(appBar.elevation, 0);
    expect(appBar.centerTitle, isFalse);
    expect(appBar.titleSpacing, 16);
    expect(appBar.toolbarHeight, 56);
  });

  testWidgets('alterna para a aba de perfil', (WidgetTester tester) async {
    await tester.pumpWidget(const Tela2App());

    await tester.tap(find.text('Perfil'));
    await tester.pump();

    final title = tester.widget<Text>(
      find.descendant(of: find.byType(AppBar), matching: find.byType(Text)),
    );
    expect(title.data, 'Perfil');
  });
}
