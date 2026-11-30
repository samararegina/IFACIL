import 'package:app_ifacil/Aluno/models/topico.dart';
import 'package:app_ifacil/Aluno/widgets/barra_progresso.dart';
import 'package:app_ifacil/Aluno/widgets/materia_tag.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Card de um tópico na lista de questões, com o progresso.
class TopicoCard extends StatelessWidget {
  const TopicoCard({super.key, required this.topico, required this.onTap});

  final Topico topico;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            topico.titulo,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (topico.concluido) ...[
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.check_circle,
                            color: AppColors.verde,
                            size: 20,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${topico.respondidas}/${topico.total} questões respondidas',
                style: const TextStyle(color: AppColors.textoSecundario),
              ),
              const SizedBox(height: 12),
              BarraProgresso(
                valor: topico.progresso,
                cor: topico.materia.cor,
              ),
              const SizedBox(height: 12),
              MateriaTag(materia: topico.materia),
            ],
          ),
        ),
      ),
    );
  }
}
