import 'package:app_ifacil/Aluno/widgets/icone_destaque.dart';
import 'package:flutter/material.dart';

/// Card de atalho com ícone e nome (ex.: "Questões", "Simulados").
class AtalhoCard extends StatelessWidget {
  const AtalhoCard({
    super.key,
    required this.icone,
    required this.cor,
    required this.rotulo,
    required this.onTap,
  });

  final IconData icone;
  final Color cor;
  final String rotulo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconeDestaque(icone: icone, cor: cor),
            const SizedBox(height: 8),
            Text(rotulo, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
