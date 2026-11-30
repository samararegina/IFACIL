import 'package:app_ifacil/Aluno/models/aluno_ranking.dart';
import 'package:app_ifacil/Aluno/widgets/avatar_iniciais.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Cor da medalha: ouro, prata e bronze para os 3 primeiros.
Color corDaPosicao(int posicao) => switch (posicao) {
  1 => AppColors.laranja,
  2 => AppColors.prata,
  3 => AppColors.bronze,
  _ => AppColors.textoSecundario,
};

/// Uma linha do ranking. A linha do aluno logado fica destacada.
///
/// [compacto] esconde os pontos da semana (usado no Início).
class RankingTile extends StatelessWidget {
  const RankingTile({super.key, required this.item, this.compacto = false});

  final AlunoRanking item;
  final bool compacto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        dense: compacto,
        tileColor: item.ehVoce ? AppColors.verdeClaro : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: AppRaio.borda,
          side: item.ehVoce
              ? const BorderSide(color: AppColors.verde)
              : BorderSide.none,
        ),
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 32,
              child: Text(
                '#${item.posicao}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            AvatarIniciais(
              iniciais: item.iniciais,
              raio: compacto ? 16 : 20,
              cor: item.ehVoce ? AppColors.verde : corDaPosicao(item.posicao),
            ),
          ],
        ),
        title: Text(
          item.ehVoce ? '${item.nome} (Você)' : item.nome,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: item.ehVoce ? FontWeight.w700 : FontWeight.w500,
            color: item.ehVoce ? AppColors.verde : AppColors.texto,
          ),
        ),
        subtitle: compacto
            ? null
            : Text('+${item.pontosSemana} esta semana'),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${item.pontos}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (!compacto)
              const Text(
                'pontos',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textoSecundario,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
