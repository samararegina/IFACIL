import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Barra de progresso arredondada. [valor] vai de 0 a 1.
class BarraProgresso extends StatelessWidget {
  const BarraProgresso({
    super.key,
    required this.valor,
    this.cor = AppColors.verde,
    this.altura = 8,
  });

  final double valor;
  final Color cor;
  final double altura;

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: valor.clamp(0.0, 1.0).toDouble(),
      minHeight: altura,
      color: cor,
      backgroundColor: AppColors.borda,
      borderRadius: BorderRadius.circular(altura),
    );
  }
}
