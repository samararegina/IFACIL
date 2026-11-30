import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/Aluno/widgets/barra_progresso.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Progresso de uma matéria: nome, porcentagem, barra e total respondido.
class ProgressoMateria extends StatelessWidget {
  const ProgressoMateria({
    super.key,
    required this.materia,
    required this.progresso,
    required this.respondidas,
  });

  final Materia materia;
  final double progresso;
  final int respondidas;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(materia.nome)),
              Text(
                '${(progresso * 100).round()}%',
                style: TextStyle(
                  color: materia.cor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          BarraProgresso(valor: progresso, cor: materia.cor),
          const SizedBox(height: 4),
          Text(
            '$respondidas questões respondidas',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textoSecundario,
            ),
          ),
        ],
      ),
    );
  }
}
