import 'package:app_ifacil/Aluno/models/material_estudo.dart';
import 'package:app_ifacil/Aluno/widgets/icone_destaque.dart';
import 'package:app_ifacil/Aluno/widgets/materia_tag.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/utils/avisos.dart';
import 'package:flutter/material.dart';

/// Card de um material (PDF ou vídeo) com os botões de ação.
class MaterialCard extends StatelessWidget {
  const MaterialCard({super.key, required this.material});

  final MaterialEstudo material;

  @override
  Widget build(BuildContext context) {
    final cor = material.materia.cor;
    final ehVideo = material.tipo == TipoMaterial.video;

    final estiloBotaoCheio = FilledButton.styleFrom(
      backgroundColor: cor,
      minimumSize: const Size(64, 44),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconeDestaque(
              icone: ehVideo
                  ? Icons.videocam_outlined
                  : Icons.description_outlined,
              cor: cor,
              fundo: material.materia.corClara,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    material.titulo,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      MateriaTag(materia: material.materia),
                      Text(
                        material.detalhe,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textoSecundario,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (ehVideo)
                    FilledButton.icon(
                      style: estiloBotaoCheio,
                      onPressed: () => mostrarEmBreve(context, 'Vídeo'),
                      icon: const Icon(Icons.play_circle_outline),
                      label: const Text('Assistir vídeo'),
                    )
                  else
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: cor,
                              side: BorderSide(color: cor),
                              minimumSize: const Size(64, 44),
                            ),
                            onPressed: () =>
                                mostrarEmBreve(context, 'Abrir online'),
                            icon: const Icon(Icons.open_in_new, size: 18),
                            label: const Text('Abrir'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton.icon(
                            style: estiloBotaoCheio,
                            onPressed: () => mostrarEmBreve(context, 'Download'),
                            icon: const Icon(Icons.download, size: 18),
                            label: const Text('Baixar'),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
