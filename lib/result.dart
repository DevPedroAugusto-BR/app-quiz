import 'package:flutter/material.dart';

class Result extends StatelessWidget {

  final int pontuacao;
  final void Function() reiniciarQuestionario;

  Result(this.pontuacao, this.reiniciarQuestionario);

  String get fraseResultado {
  if (pontuacao >= 30) {
    return 'Parabéns, você fechou o quiz!';
  } else if (pontuacao >= 20) {
    return 'Você acertou duas questões';
  } else if (pontuacao >= 10) {
    return 'Você acertou uma questão';
  } else {
    return 'Meu filho, estuda viu!?';
  }
}

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget> [
        Center(
          child: Text(
            fraseResultado,
            style: TextStyle(fontSize: 28),
          ),
        ),
        ElevatedButton(
          child: Text(
            'Reiniciar Teste?',
            style: TextStyle(
              fontSize: 18
            ),
          ),
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.blue,
          ),
          onPressed: reiniciarQuestionario,
        ),
      ],
    );
  }
}