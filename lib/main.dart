import 'package:flutter/material.dart';
import 'package:projeto_quiz/result.dart';
import 'package:projeto_quiz/questionnaire.dart';

main() {
  runApp(PerguntaApp());
}

//Quando começa com _, significa que o atributo é privado

class _PerguntaAppState extends State<PerguntaApp> {
  var _questionSelected = 0;
  var _pontuacaoTotal = 0;

  final List<Map<String, Object>> _perguntas = [
    {
      'texto': 'Selecione a Alternativa correta (Matemática)',
      'respostas': [
        {'texto': 'A derivada da constante é zero', 'pontuacao': 10},
        {'texto': 'Todo número elevado à 0 é o próprio zero', 'pontuacao': 2},
        {'texto': '0 não é o elemento neutro da soma', 'pontuacao': 2},
        {'texto': 'A + (B + C) não equivale à (A + B) + C', 'pontuacao': 2},
      ],
    },
    {
      'texto': 'Assinale a alternativa correta (Português)',
      'respostas': [
        {'texto': 'Plural de "cidadão" é "cidadões"', 'pontuacao': 2},
        {'texto': 'O correto é "menas" pessoas', 'pontuacao': 2},
        {'texto': 'A palavra "exceção" está corretamente acentuada', 'pontuacao': 10},
        {'texto': 'A forma correta é "há muitos anos atrás"', 'pontuacao': 2},
      ],
    },
    {
      'texto': 'Qual destas é uma afirmação correta sobre Ciências Gerais?',
      'respostas': [
        {'texto': 'O Sol gira ao redor da Terra', 'pontuacao': 1},
        {'texto': 'A água ferve a 100°C ao nível do mar', 'pontuacao': 10},
        {'texto': 'Plantas não fazem fotossíntese', 'pontuacao': 2},
        {'texto': 'O ser humano possui três corações', 'pontuacao': 3},
      ],
    },
  ];

  void _responseClick(int pontuacao) {
    if (temPerguntaSelecionada) {
      setState(() {
        _questionSelected++;
        _pontuacaoTotal += pontuacao;
      });
    }
  }

  void _reiniciarQuestionario() {
    setState(() {
      _questionSelected = 0;
      _pontuacaoTotal = 0;
    });
  }

  bool get temPerguntaSelecionada {
    return _questionSelected < _perguntas.length;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Quiz')),
        body: temPerguntaSelecionada
            ? Questionnaire(
                perguntas: _perguntas,
                perguntaSelecionada: _questionSelected,
                responder: _responseClick,
              )
            : Result(_pontuacaoTotal, _reiniciarQuestionario),
      ),
    );
  }
}

class PerguntaApp extends StatefulWidget {
  _PerguntaAppState createState() {
    return _PerguntaAppState();
  }
}
