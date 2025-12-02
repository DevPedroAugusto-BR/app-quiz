import 'package:flutter/material.dart';
import './question.dart';
import './response.dart';

class Questionnaire extends StatelessWidget {
  
  final List<Map<String, Object>> perguntas;
  final int perguntaSelecionada;
  final void Function(int) responder;

  Questionnaire({
    required this.perguntas,
    required this.perguntaSelecionada,
    required this.responder,
  });

  bool get temPerguntaSelecionada {
    return perguntaSelecionada < perguntas.length;
  }
  @override
  Widget build(BuildContext context) {

    List<Map<String, Object>> respostas = temPerguntaSelecionada 
    ? (perguntas[perguntaSelecionada]['respostas'] as List<Map<String, Object>>)
    : [];

    return Column(
          children: <Widget> [
            Questao(perguntas[perguntaSelecionada]['texto'] as String),
              ...respostas.map((resp) {
                return Response(resp['texto'].toString(), 
                () => responder(resp['pontuacao'] as int),
                );
              })
              .toList(),
            ],
        );
  }
}