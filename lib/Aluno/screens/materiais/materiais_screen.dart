import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/Aluno/models/material_estudo.dart';
import 'package:app_ifacil/Aluno/screens/materiais/widgets/material_card.dart';
import 'package:app_ifacil/Aluno/screens/shell/aluno_shell.dart';
import 'package:app_ifacil/Aluno/services/materiais_service.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/estados.dart';
import 'package:app_ifacil/Aluno/widgets/filtro_materias.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:flutter/material.dart';

/// Materiais de estudo cadastrados pelos professores, com filtro.
class MateriaisScreen extends StatefulWidget {
  const MateriaisScreen({super.key});

  @override
  State<MateriaisScreen> createState() => _MateriaisScreenState();
}

class _MateriaisScreenState extends State<MateriaisScreen> {
  Materia? _filtro; // null = todos

  late final Stream<List<MaterialEstudo>> _materiais =
      MateriaisService.acompanharMateriais();
  late final Stream<Set<String>> _lidos = MateriaisService.acompanharLidos();

  @override
  Widget build(BuildContext context) {
    return AlunoScaffold(
      titulo: 'Materiais',
      onVoltar: () => AlunoShell.irPara(context, AbaAluno.inicio),
      body: StreamBuilder<List<MaterialEstudo>>(
        stream: _materiais,
        builder: (context, snapshot) {
          return StreamBuilder<Set<String>>(
            stream: _lidos,
            builder: (context, lidos) => ResponsiveBody(
              espaco: 12,
              children: [
                FiltroMaterias(
                  selecionada: _filtro,
                  rotuloTodas: 'Todos',
                  onChanged: (materia) => setState(() => _filtro = materia),
                ),
                ..._conteudo(snapshot, lidos.data ?? const {}),
              ],
            ),
          );
        },
      ),
    );
  }

  List<Widget> _conteudo(
    AsyncSnapshot<List<MaterialEstudo>> snapshot,
    Set<String> lidos,
  ) {
    if (snapshot.hasError) return const [EstadoVazio.erro()];
    if (!snapshot.hasData) return const [Carregando()];

    final materiais = snapshot.data!
        .where((m) => _filtro == null || m.materia == _filtro)
        .toList();

    if (materiais.isEmpty) {
      return const [
        EstadoVazio(
          icone: Icons.menu_book_outlined,
          mensagem: 'Os professores ainda não adicionaram materiais aqui.',
        ),
      ];
    }

    return [
      for (final material in materiais)
        MaterialCard(material: material, lido: lidos.contains(material.id)),
    ];
  }
}
