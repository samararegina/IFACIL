import 'package:app_ifacil/Aluno/models/material_estudo.dart';
import 'package:app_ifacil/Aluno/services/missao_service.dart';
import 'package:app_ifacil/Aluno/widgets/icone_destaque.dart';
import 'package:app_ifacil/Aluno/widgets/materia_tag.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:app_ifacil/core/utils/avisos.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Card de um material (arquivo ou vídeo). O botão abre o link cadastrado
/// pelo professor no navegador ou no app de vídeo do celular. Se o material
/// tiver um vídeo de apoio, aparece um segundo botão para ele.
class MaterialCard extends StatelessWidget {
  const MaterialCard({super.key, required this.material, this.lido = false});

  final MaterialEstudo material;

  /// true se o aluno já abriu este material alguma vez.
  final bool lido;

  /// Abre [url] fora do app. Abrir o material ou o vídeo de apoio conta
  /// como leitura.
  Future<void> _abrir(BuildContext context, String url) async {
    final link = Uri.tryParse(url);
    var abriu = false;

    if (link != null) {
      try {
        abriu = await launchUrl(link, mode: LaunchMode.externalApplication);
      } catch (_) {
        abriu = false;
      }
    }

    if (!abriu) {
      if (context.mounted) {
        mostrarAviso(context, 'Não foi possível abrir este material.');
      }
      return;
    }

    // Conta como leitura para a missão do dia.
    try {
      await MissaoService.registrarLeitura(material.id);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final cor = material.materia.cor;
    final ehVideo = material.tipo == TipoMaterial.video;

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
                  // Título com o selo "Lido" no canto superior direito.
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          material.titulo,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (lido) ...[
                        const SizedBox(width: 8),
                        const _SeloLido(),
                      ],
                    ],
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      MateriaTag(materia: material.materia),
                      if (material.autorNome.isNotEmpty)
                        Text(
                          'Prof. ${material.autorNome}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textoSecundario,
                          ),
                        ),
                    ],
                  ),
                  if (material.descricao.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      material.descricao,
                      style: const TextStyle(color: AppColors.textoSecundario),
                    ),
                  ],
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: cor,
                      minimumSize: const Size(64, 44),
                    ),
                    onPressed: () => _abrir(context, material.url),
                    icon: Icon(
                      ehVideo ? Icons.play_circle_outline : Icons.open_in_new,
                    ),
                    label: Text(ehVideo ? 'Assistir vídeo' : 'Abrir material'),
                  ),
                  if (material.temVideoApoio) ...[
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: cor,
                        side: BorderSide(color: cor),
                        minimumSize: const Size(64, 44),
                      ),
                      onPressed: () => _abrir(context, material.videoUrl),
                      icon: const Icon(Icons.play_circle_outline),
                      label: const Text('Vídeo de apoio'),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Selo verde "✓ Lido".
class _SeloLido extends StatelessWidget {
  const _SeloLido();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: const BoxDecoration(
        color: AppColors.verdeClaro,
        borderRadius: AppRaio.borda,
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle, size: 16, color: AppColors.verde),
          SizedBox(width: 4),
          Text(
            'Lido',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.verde,
            ),
          ),
        ],
      ),
    );
  }
}
