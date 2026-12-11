import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/models/aluno_ranking.dart';
import 'package:app_ifacil/Aluno/services/ranking_service.dart';
import 'package:app_ifacil/Aluno/widgets/avatar_usuario.dart';
import 'package:app_ifacil/Aluno/widgets/estados.dart';
import 'package:app_ifacil/Aluno/widgets/ranking_tile.dart';
import 'package:app_ifacil/Aluno/widgets/secao_card.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Card "Sua posição" do Início: posição do aluno + top 3 (do banco).
class PosicaoRankingCard extends StatefulWidget {
  const PosicaoRankingCard({super.key});

  @override
  State<PosicaoRankingCard> createState() => _PosicaoRankingCardState();
}

class _PosicaoRankingCardState extends State<PosicaoRankingCard> {
  late final Stream<List<AlunoRanking>> _ranking =
      RankingService.acompanharRanking();

  @override
  Widget build(BuildContext context) {
    return SecaoCard(
      titulo: 'Sua posição',
      acao: TextButton(
        onPressed: () => Navigator.pushNamed(context, AlunoRoutes.ranking),
        child: const Text('Ver ranking'),
      ),
      child: StreamBuilder<List<AlunoRanking>>(
        stream: _ranking,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return EstadoVazio.erro(detalhe: snapshot.error);
          }
          if (!snapshot.hasData) return const Carregando();

          final ranking = snapshot.data!;
          final eu = ranking.where((item) => item.ehVoce).firstOrNull;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _MinhaPosicao(eu: eu),
              if (ranking.isNotEmpty) ...[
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
                for (final item in ranking.take(3))
                  RankingTile(item: item, compacto: true),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Quadro verde com a posição e os pontos do aluno logado.
class _MinhaPosicao extends StatelessWidget {
  const _MinhaPosicao({required this.eu});

  final AlunoRanking? eu;

  @override
  Widget build(BuildContext context) {
    final eu = this.eu;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.verdeClaro,
        borderRadius: AppRaio.borda,
        border: Border.all(color: AppColors.verde),
      ),
      child: Row(
        children: [
          const AvatarUsuario(
            raio: 26,
            cor: AppColors.verde,
            corTexto: Colors.white,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: eu == null
                ? const Text(
                    'Responda sua primeira questão para entrar no ranking!',
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '#${eu.posicao} ',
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
                        '${eu.pontos} pontos · '
                        '+${eu.pontosSemana} esta semana',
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
    );
  }
}
