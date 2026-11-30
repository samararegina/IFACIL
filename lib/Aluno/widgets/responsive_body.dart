import 'package:flutter/material.dart';

/// Corpo rolável padrão das telas do aluno.
///
/// - Em celular ocupa a largura toda.
/// - Em tablet/web o conteúdo fica centralizado com largura máxima,
///   para não esticar os cards.
/// - Coloca um espaço igual entre os itens.
/// - [cabecalho] (opcional) ocupa a largura toda e rola junto.
class ResponsiveBody extends StatelessWidget {
  const ResponsiveBody({
    super.key,
    required this.children,
    this.cabecalho,
    this.espaco = 16,
    this.larguraMaxima = 640,
    this.padding = const EdgeInsets.all(16),
  });

  final List<Widget> children;
  final Widget? cabecalho;
  final double espaco;
  final double larguraMaxima;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ?cabecalho,
        Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: larguraMaxima),
            child: Padding(
              padding: padding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, filho) in children.indexed) ...[
                    if (i > 0) SizedBox(height: espaco),
                    filho,
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
