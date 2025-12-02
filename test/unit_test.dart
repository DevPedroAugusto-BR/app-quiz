/* import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_quiz/main.dart';

void main() {
  group('PerguntaApp State Tests', () {
    test('temPerguntaSelecionada returns true when questions remain', () {
      final state = _PerguntaAppState();
      expect(state.temPerguntaSelecionada, true);
    });

    test('temPerguntaSelecionada returns false when all questions answered', () {
      final state = _PerguntaAppState();
      state._questionSelected = 3; // Assuming 3 questions
      expect(state.temPerguntaSelecionada, false);
    });

    test('_responseClick updates question index and score', () {
      final state = _PerguntaAppState();
      final initialScore = state._pontuacaoTotal;
      final initialQuestion = state._questionSelected;

      state._responseClick(10);

      expect(state._questionSelected, initialQuestion + 1);
      expect(state._pontuacaoTotal, initialScore + 10);
    });

    test('_reiniciarQuestionario resets state', () {
      final state = _PerguntaAppState();
      state._questionSelected = 2;
      state._pontuacaoTotal = 20;

      state._reiniciarQuestionario();

      expect(state._questionSelected, 0);
      expect(state._pontuacaoTotal, 0);
    });
  });
}
 */