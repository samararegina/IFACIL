import 'package:app_ifacil/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('O app abre na tela de login do aluno', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Bem-vindo ao IFácil'), findsOneWidget);
    expect(find.text('Entrar'), findsWidgets);
  });
}
