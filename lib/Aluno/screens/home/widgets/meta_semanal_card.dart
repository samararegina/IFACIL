import 'package:app_ifacil/Aluno/widgets/barra_progresso.dart';
import 'package:app_ifacil/Aluno/widgets/secao_card.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Meta semanal com um círculo de progresso.
class MetaSemanalCard extends StatelessWidget {
  const MetaSemanalCard({super.key, required this.feitas, required this.total});

  final int feitas;
  final int total;

  @override
  Widget build(BuildContext context) {
    final progresso = feitas / total;
    final porcentagem = (progresso * 100).round();

    return SecaoCard(
      titulo: 'Meta semanal',
      child: Row(
        children: [
          SizedBox(
            width: 96,
            height: 96,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: progresso,
                  strokeWidth: 10,
                  backgroundColor: AppColors.borda,
                  strokeCap: StrokeCap.round,
                ),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$porcentagem%',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Text(
                        'completo',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.textoSecundario,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Você está indo muito bem! Continue assim para atingir '
                  'sua meta de $total questões esta semana.',
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: BarraProgresso(valor: progresso)),
                    const SizedBox(width: 8),
                    Text('$feitas/$total'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
