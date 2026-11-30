import 'package:app_ifacil/Aluno/widgets/icone_destaque.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Uma conquista (medalha). Se [desbloqueada] for false, fica cinza.
class ConquistaItem extends StatelessWidget {
  const ConquistaItem({
    super.key,
    required this.icone,
    required this.cor,
    required this.titulo,
    this.desbloqueada = true,
  });

  final IconData icone;
  final Color cor;
  final String titulo;
  final bool desbloqueada;

  @override
  Widget build(BuildContext context) {
    final corFinal = desbloqueada ? cor : AppColors.prata;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconeDestaque(icone: icone, cor: corFinal, tamanho: 56),
        const SizedBox(height: 8),
        Text(
          titulo,
          textAlign: TextAlign.center,
          maxLines: 2,
          style: TextStyle(
            fontSize: 12,
            color: desbloqueada ? AppColors.texto : AppColors.textoSecundario,
          ),
        ),
      ],
    );
  }
}
