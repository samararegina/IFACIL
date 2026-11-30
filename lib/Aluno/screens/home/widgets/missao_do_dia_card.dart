import 'package:app_ifacil/Aluno/widgets/barra_progresso.dart';
import 'package:app_ifacil/Aluno/widgets/icone_destaque.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Card laranja da missão do dia (ex.: "Responda 10 questões").
class MissaoDoDiaCard extends StatelessWidget {
  const MissaoDoDiaCard({
    super.key,
    required this.descricao,
    required this.feitas,
    required this.total,
    required this.recompensa,
  });

  final String descricao;
  final int feitas;
  final int total;
  final String recompensa;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.laranjaClaro,
      shape: RoundedRectangleBorder(
        borderRadius: AppRaio.borda,
        side: const BorderSide(color: AppColors.laranja),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const IconeDestaque(
              icone: Icons.track_changes,
              cor: Colors.white,
              fundo: AppColors.laranja,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'MISSÃO DO DIA',
                    style: TextStyle(
                      color: AppColors.laranja,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    descricao,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: BarraProgresso(
                          valor: feitas / total,
                          cor: AppColors.laranja,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('$feitas/$total'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    recompensa,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textoSecundario,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
