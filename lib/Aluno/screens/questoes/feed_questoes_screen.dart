import 'package:app_ifacil/Aluno/models/questao.dart';
import 'package:app_ifacil/Aluno/models/topico.dart';
import 'package:app_ifacil/Aluno/screens/questoes/widgets/questao_card.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:app_ifacil/Aluno/services/questoes_service.dart';
import 'package:app_ifacil/Aluno/widgets/estados.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:flutter/material.dart';

/// Feed de questões de um tópico (vindas do banco).
///
/// Abre por cima da lista de questões (tem botão de voltar).
class FeedQuestoesScreen extends StatefulWidget {
  const FeedQuestoesScreen({super.key, required this.topico});

  final Topico topico;

  @override
  State<FeedQuestoesScreen> createState() => _FeedQuestoesScreenState();
}

class _FeedQuestoesScreenState extends State<FeedQuestoesScreen> {
  late final Stream<List<Questao>> _questoes =
      QuestoesService.acompanharQuestoes();
  late final Stream<Map<String, int>> _respostas =
      DesempenhoService.acompanharRespostas();

  @override
  Widget build(BuildContext context) {
    final topico = widget.topico;

    return Scaffold(
      appBar: AppBar(title: Text(topico.titulo)),
      body: SafeArea(
        top: false,
        child: StreamBuilder<List<Questao>>(
          stream: _questoes,
          builder: (context, questoes) {
            return StreamBuilder<Map<String, int>>(
              stream: _respostas,
              builder: (context, respostas) {
                if (questoes.hasError) {
                  return const ResponsiveBody(children: [EstadoVazio.erro()]);
                }
                // Espera as duas listas para já mostrar o que foi respondido.
                if (!questoes.hasData || !respostas.hasData) {
                  return const ResponsiveBody(children: [Carregando()]);
                }

                final doTopico = questoes.data!
                    .where(
                      (q) =>
                          q.materia == topico.materia &&
                          q.topico == topico.titulo,
                    )
                    .toList();

                if (doTopico.isEmpty) {
                  return const ResponsiveBody(
                    children: [
                      EstadoVazio(
                        icone: Icons.quiz_outlined,
                        mensagem: 'Este tópico ainda não tem questões.',
                      ),
                    ],
                  );
                }

                return ResponsiveBody(
                  children: [
                    for (final questao in doTopico)
                      QuestaoCard(
                        // A chave mantém a resposta certa em cada card.
                        key: ValueKey(questao.id),
                        questao: questao,
                        alternativaAnterior: respostas.data![questao.id],
                      ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
