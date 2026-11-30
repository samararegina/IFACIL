import 'package:app_ifacil/Aluno/data/dados_mock.dart';
import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/Aluno/screens/materiais/widgets/material_card.dart';
import 'package:app_ifacil/Aluno/screens/shell/aluno_shell.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/filtro_materias.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:flutter/material.dart';

/// Materiais de estudo (PDFs e videoaulas), com filtro por matéria.
class MateriaisScreen extends StatefulWidget {
  const MateriaisScreen({super.key});

  @override
  State<MateriaisScreen> createState() => _MateriaisScreenState();
}

class _MateriaisScreenState extends State<MateriaisScreen> {
  Materia? _filtro; // null = todos

  @override
  Widget build(BuildContext context) {
    final materiais = DadosMock.materiais
        .where((m) => _filtro == null || m.materia == _filtro)
        .toList();

    return AlunoScaffold(
      titulo: 'Materiais',
      onVoltar: () => AlunoShell.irPara(context, AbaAluno.inicio),
      body: ResponsiveBody(
        espaco: 12,
        children: [
          FiltroMaterias(
            selecionada: _filtro,
            rotuloTodas: 'Todos',
            onChanged: (materia) => setState(() => _filtro = materia),
          ),
          for (final material in materiais) MaterialCard(material: material),
        ],
      ),
    );
  }
}
