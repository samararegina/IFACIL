import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/Aluno/models/questao.dart';
import 'package:app_ifacil/Aluno/screens/questoes/widgets/topico_card.dart';
import 'package:app_ifacil/Aluno/screens/shell/aluno_shell.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:app_ifacil/Aluno/services/questoes_service.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/estados.dart';
import 'package:app_ifacil/Aluno/widgets/filtro_materias.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:flutter/material.dart';

/// Lista de tópicos de questões (vindas do banco), com filtro por matéria.
class QuestoesScreen extends StatefulWidget {
  const QuestoesScreen({super.key});

  @override
  State<QuestoesScreen> createState() => _QuestoesScreenState();
}

class _QuestoesScreenState extends State<QuestoesScreen> {
  Materia? _filtro; // null = todas

  // Criados uma vez só, para não reconectar ao banco a cada filtro.
  late final Stream<List<Questao>> _questoes =
      QuestoesService.acompanharQuestoes();
  late final Stream<Map<String, int>> _respostas =
      DesempenhoService.acompanharRespostas();

  @override
  Widget build(BuildContext context) {
    return AlunoScaffold(
      titulo: 'Questões',
      onVoltar: () => AlunoShell.irPara(context, AbaAluno.inicio),
      body: StreamBuilder<List<Questao>>(
        stream: _questoes,
        builder: (context, questoes) {
          return StreamBuilder<Map<String, int>>(
            stream: _respostas,
            builder: (context, respostas) {
              return ResponsiveBody(
                espaco: 12,
                children: [
                  FiltroMaterias(
                    selecionada: _filtro,
                    onChanged: (materia) => setState(() => _filtro = materia),
                  ),
                  ..._conteudo(questoes, respostas.data ?? const {}),
                ],
              );
            },
          );
        },
      ),
    );
  }

  List<Widget> _conteudo(
    AsyncSnapshot<List<Questao>> questoes,
    Map<String, int> respostas,
  ) {
    if (questoes.hasError) return const [EstadoVazio.erro()];
    if (!questoes.hasData) return const [Carregando()];

    final topicos = QuestoesService.agruparPorTopico(
      questoes.data!,
      respostas,
    ).where((t) => _filtro == null || t.materia == _filtro).toList();

    if (topicos.isEmpty) {
      return const [
        EstadoVazio(
          icone: Icons.quiz_outlined,
          mensagem: 'Ainda não há questões cadastradas aqui.',
        ),
      ];
    }

    return [
      for (final topico in topicos)
        TopicoCard(
          topico: topico,
          onTap: () => Navigator.pushNamed(
            context,
            AlunoRoutes.feedQuestoes,
            arguments: topico,
          ),
        ),
    ];
  }
}
