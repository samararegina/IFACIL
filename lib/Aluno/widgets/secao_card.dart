import 'package:flutter/material.dart';

/// Card com título no topo e conteúdo embaixo.
///
/// [acao] aparece à direita do título (ex.: botão "Ver ranking").
class SecaoCard extends StatelessWidget {
  const SecaoCard({
    super.key,
    required this.titulo,
    required this.child,
    this.acao,
  });

  final String titulo;
  final Widget child;
  final Widget? acao;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    titulo,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                ?acao,
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
