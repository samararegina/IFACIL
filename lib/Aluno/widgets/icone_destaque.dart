import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Ícone dentro de um quadrado arredondado colorido.
///
/// Se [fundo] não for informado, usa a própria [cor] bem clarinha.
class IconeDestaque extends StatelessWidget {
  const IconeDestaque({
    super.key,
    required this.icone,
    required this.cor,
    this.fundo,
    this.tamanho = 44,
  });

  final IconData icone;
  final Color cor;
  final Color? fundo;
  final double tamanho;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        color: fundo ?? cor.withValues(alpha: 0.12),
        borderRadius: AppRaio.borda,
      ),
      child: Icon(icone, color: cor, size: tamanho * 0.55),
    );
  }
}
