import 'package:app_ifacil/Aluno/data/dados_mock.dart';
import 'package:app_ifacil/Aluno/models/topico.dart';
import 'package:app_ifacil/Aluno/screens/questoes/widgets/questao_card.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:flutter/material.dart';

/// Feed de questões de um tópico.
///
/// Abre por cima da lista de questões (tem botão de voltar).
class FeedQuestoesScreen extends StatelessWidget {
  const FeedQuestoesScreen({super.key, required this.topico});

  final Topico topico;

  @override
  Widget build(BuildContext context) {
    // Por enquanto filtra só pela matéria do tópico.
    final questoes = DadosMock.questoes
        .where((q) => q.materia == topico.materia)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(topico.titulo)),
      body: SafeArea(
        top: false,
        child: ResponsiveBody(
          children: [
            for (final questao in questoes) QuestaoCard(questao: questao),
          ],
        ),
      ),
    );
  }
}
