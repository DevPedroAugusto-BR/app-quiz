/* import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_quiz/main.dart';
import 'package:projeto_quiz/questionnaire.dart';
import 'package:projeto_quiz/result.dart';

void main() {
  testWidgets('Quiz app displays first question', (WidgetTester tester) async {
    await tester.pumpWidget(PerguntaApp());

    expect(find.text('Selecione a Alternativa correta (Matemática)'), findsOneWidget);
    expect(find.text('A derivada da constante é zero'), findsOneWidget);
  });

  testWidgets('Answering a question updates the score and moves to next question', (WidgetTester tester) async {
    await tester.pumpWidget(PerguntaApp());

    await tester.tap(find.text('A derivada da constante é zero'));
    await tester.pump();

    expect(find.text('Assinale a alternativa correta (Português)'), findsOneWidget);
  });

  testWidgets('Completing quiz shows result', (WidgetTester tester) async {
    await tester.pumpWidget(PerguntaApp());

    // Answer all questions
    await tester.tap(find.text('A derivada da constante é zero'));
    await tester.pump();
    await tester.tap(find.text('A palavra "exceção" está corretamente acentuada'));
    await tester.pump();
    await tester.tap(find.text('A água ferve a 100°C ao nível do mar'));
    await tester.pump();

    expect(find.textContaining('Pontuação'), findsOneWidget);
  });

  testWidgets('Restart quiz resets to first question', (WidgetTester tester) async {
    await tester.pumpWidget(PerguntaApp());

    // Complete the quiz
    await tester.tap(find.text('A derivada da constante é zero'));
    await tester.pump();
    await tester.tap(find.text('A palavra "exceção" está corretamente acentuada'));
    await tester.pump();
    await tester.tap(find.text('A água ferve a 100°C ao nível do mar'));
    await tester.pump();

    // Tap restart button
    await tester.tap(find.text('Reiniciar?'));
    await tester.pump();

    expect(find.text('Selecione a Alternativa correta (Matemática)'), findsOneWidget);
  });
}
 */