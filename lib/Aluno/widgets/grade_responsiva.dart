import 'package:flutter/material.dart';

/// Grade que escolhe sozinha quantas colunas cabem na tela.
///
/// Cada item tem no máximo [larguraMaxItem] de largura e altura fixa
/// [alturaItem]. Em celular cabem menos colunas, em tablet cabem mais.
class GradeResponsiva extends StatelessWidget {
  const GradeResponsiva({
    super.key,
    required this.children,
    this.larguraMaxItem = 160,
    this.alturaItem = 140,
    this.espaco = 12,
  });

  final List<Widget> children;
  final double larguraMaxItem;
  final double alturaItem;
  final double espaco;

  @override
  Widget build(BuildContext context) {
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: larguraMaxItem,
        mainAxisExtent: alturaItem,
        crossAxisSpacing: espaco,
        mainAxisSpacing: espaco,
      ),
      children: children,
    );
  }
}
