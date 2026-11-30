import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/data/dados_mock.dart';
import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/Aluno/screens/questoes/widgets/topico_card.dart';
import 'package:app_ifacil/Aluno/screens/shell/aluno_shell.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/filtro_materias.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:flutter/material.dart';

/// Lista de tópicos de questões, com filtro por matéria.
class QuestoesScreen extends StatefulWidget {
  const QuestoesScreen({super.key});

  @override
  State<QuestoesScreen> createState() => _QuestoesScreenState();
}

class _QuestoesScreenState extends State<QuestoesScreen> {
  Materia? _filtro; // null = todas

  @override
  Widget build(BuildContext context) {
    final topicos = DadosMock.topicos
        .where((t) => _filtro == null || t.materia == _filtro)
        .toList();

    return AlunoScaffold(
      titulo: 'Questões',
      onVoltar: () => AlunoShell.irPara(context, AbaAluno.inicio),
      body: ResponsiveBody(
        espaco: 12,
        children: [
          FiltroMaterias(
            selecionada: _filtro,
            onChanged: (materia) => setState(() => _filtro = materia),
          ),
          for (final topico in topicos)
            TopicoCard(
              topico: topico,
              onTap: () => Navigator.pushNamed(
                context,
                AlunoRoutes.feedQuestoes,
                arguments: topico,
              ),
            ),
        ],
      ),
    );
  }
}
