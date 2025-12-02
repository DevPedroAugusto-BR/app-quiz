/* import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:projeto_quiz/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Full quiz flow integration test', (WidgetTester tester) async {
    await tester.pumpWidget(PerguntaApp());

    // Verify initial question
    expect(find.text('Selecione a Alternativa correta (Matemática)'), findsOneWidget);

    // Answer first question
    await tester.tap(find.text('A derivada da constante é zero'));
    await tester.pumpAndSettle();

    // Verify second question
    expect(find.text('Assinale a alternativa correta (Português)'), findsOneWidget);

    // Answer second question
    await tester.tap(find.text('A palavra "exceção" está corretamente acentuada'));
    await tester.pumpAndSettle();

    // Verify third question
    expect(find.text('Qual destas é uma afirmação correta sobre Ciências Gerais?'), findsOneWidget);

    // Answer third question
    await tester.tap(find.text('A água ferve a 100°C ao nível do mar'));
    await tester.pumpAndSettle();

    // Verify result screen
    expect(find.textContaining('Pontuação'), findsOneWidget);
    expect(find.text('Reiniciar?'), findsOneWidget);

    // Restart quiz
    await tester.tap(find.text('Reiniciar?'));
    await tester.pumpAndSettle();

    // Verify back to first question
    expect(find.text('Selecione a Alternativa correta (Matemática)'), findsOneWidget);
  });
}
 */