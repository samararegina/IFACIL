import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/data/dados_mock.dart';
import 'package:app_ifacil/Aluno/widgets/avatar_iniciais.dart';
import 'package:app_ifacil/Aluno/widgets/ranking_tile.dart';
import 'package:app_ifacil/Aluno/widgets/secao_card.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Card "Sua posição" do Início: posição do aluno + top 3.
class PosicaoRankingCard extends StatelessWidget {
  const PosicaoRankingCard({super.key});

  @override
  Widget build(BuildContext context) {
    const aluno = DadosMock.aluno;
    final top3 = DadosMock.ranking.take(3);

    return SecaoCard(
      titulo: 'Sua posição',
      acao: TextButton(
        onPressed: () => Navigator.pushNamed(context, AlunoRoutes.ranking),
        child: const Text('Ver ranking'),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.verdeClaro,
              borderRadius: AppRaio.borda,
              border: Border.all(color: AppColors.verde),
            ),
            child: Row(
              children: [
                AvatarIniciais(iniciais: aluno.iniciais, raio: 26),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '#${aluno.posicaoRanking} ',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: AppColors.verde,
                              ),
                            ),
                            const TextSpan(text: 'no ranking geral'),
                          ],
                        ),
                      ),
                      Text(
                        '${aluno.pontos} pontos · '
                        '+${aluno.pontosSemana} esta semana',
                        style: const TextStyle(
                          color: AppColors.textoSecundario,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.trending_up, color: AppColors.verde),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'TOP 3',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.textoSecundario,
            ),
          ),
          const SizedBox(height: 8),
          for (final item in top3) RankingTile(item: item, compacto: true),
        ],
      ),
    );
  }
}
