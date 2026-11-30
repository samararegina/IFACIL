import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Faixa verde logo abaixo da barra do topo. Usada no Ranking e no Perfil.
///
/// Textos e ícones dentro dela ficam brancos automaticamente.
class CabecalhoDestaque extends StatelessWidget {
  const CabecalhoDestaque({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // Reto embaixo, continuando a barra verde (igual ao app do IFMA).
      color: AppColors.verde,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      child: DefaultTextStyle.merge(
        style: const TextStyle(color: Colors.white),
        textAlign: TextAlign.center,
        child: IconTheme.merge(
          data: const IconThemeData(color: Colors.white),
          child: Column(children: children),
        ),
      ),
    );
  }
}
