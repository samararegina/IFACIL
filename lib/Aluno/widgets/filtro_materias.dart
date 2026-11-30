import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Linha de botões para filtrar por matéria: "Todas", "Matemática"...
///
/// [selecionada] == null significa "Todas".
class FiltroMaterias extends StatelessWidget {
  const FiltroMaterias({
    super.key,
    required this.selecionada,
    required this.onChanged,
    this.rotuloTodas = 'Todas',
  });

  final Materia? selecionada;
  final ValueChanged<Materia?> onChanged;
  final String rotuloTodas;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _opcao(null, rotuloTodas),
          for (final materia in Materia.values) _opcao(materia, materia.nome),
        ],
      ),
    );
  }

  Widget _opcao(Materia? materia, String rotulo) {
    final marcada = materia == selecionada;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(rotulo),
        labelStyle: TextStyle(
          color: marcada ? Colors.white : AppColors.texto,
          fontWeight: FontWeight.w500,
        ),
        selected: marcada,
        showCheckmark: false,
        selectedColor: AppColors.verde,
        backgroundColor: AppColors.cartao,
        side: BorderSide.none,
        shape: AppRaio.forma,
        onSelected: (_) => onChanged(materia),
      ),
    );
  }
}
