import 'package:app_ifacil/Aluno/models/aluno_ranking.dart';
import 'package:app_ifacil/Aluno/widgets/avatar_iniciais.dart';
import 'package:app_ifacil/Aluno/widgets/ranking_tile.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Pódio com os 3 primeiros: 2º à esquerda, 1º no meio, 3º à direita.
class Podio extends StatelessWidget {
  const Podio({super.key, required this.top3});

  /// Até 3 alunos, já em ordem (1º, 2º, 3º). Lugares sem aluno
  /// aparecem vazios.
  final List<AlunoRanking> top3;

  @override
  Widget build(BuildContext context) {
    AlunoRanking? lugar(int i) => i < top3.length ? top3[i] : null;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: _Lugar(posicao: 2, item: lugar(1), raio: 26)),
        Expanded(
          child: _Lugar(posicao: 1, item: lugar(0), raio: 34, campeao: true),
        ),
        Expanded(child: _Lugar(posicao: 3, item: lugar(2), raio: 26)),
      ],
    );
  }
}

class _Lugar extends StatelessWidget {
  const _Lugar({
    required this.posicao,
    required this.item,
    required this.raio,
    this.campeao = false,
  });

  final int posicao;

  /// null quando ainda não há aluno nesta posição.
  final AlunoRanking? item;
  final double raio;
  final bool campeao;

  @override
  Widget build(BuildContext context) {
    final item = this.item;
    final cor = item == null ? AppColors.borda : corDaPosicao(posicao);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: campeao ? AppColors.laranjaClaro : Colors.white,
        borderRadius: AppRaio.borda,
      ),
      child: Column(
        children: [
          if (campeao)
            const Icon(Icons.emoji_events, color: AppColors.laranja),
          Badge(
            label: Text('$posicao'),
            backgroundColor: item == null ? AppColors.prata : cor,
            child: AvatarIniciais(
              iniciais: item?.iniciais ?? '?',
              raio: raio,
              cor: cor,
              corTexto: item == null ? AppColors.textoSecundario : Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item == null ? 'Vago' : item.nome.split(' ').first,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: item == null ? AppColors.textoSecundario : AppColors.texto,
            ),
          ),
          Text(
            item == null ? '–' : '${item.pontos}',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: campeao ? 18 : 15,
              color: campeao ? AppColors.laranja : AppColors.texto,
            ),
          ),
        ],
      ),
    );
  }
}
