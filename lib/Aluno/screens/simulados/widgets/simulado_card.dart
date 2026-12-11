import 'package:app_ifacil/Aluno/widgets/icone_destaque.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Card de um tipo de simulado, com lista de características,
/// botão para começar e resultado anterior no rodapé
/// (ou um aviso, se o aluno ainda não fez nenhum).
class SimuladoCard extends StatelessWidget {
  const SimuladoCard({
    super.key,
    required this.titulo,
    required this.descricao,
    required this.selo,
    required this.corSelo,
    required this.cor,
    required this.icone,
    required this.itens,
    required this.textoBotao,
    required this.onIniciar,
    required this.rotuloResultado,
    required this.resultado,
    required this.realizados,
  });

  final String titulo;
  final String descricao;
  final String selo;
  final Color corSelo;
  final Color cor;
  final IconData icone;
  final List<String> itens;
  final String textoBotao;
  final VoidCallback onIniciar;
  final String rotuloResultado;
  final String resultado;
  final int realizados;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconeDestaque(
                      icone: icone,
                      cor: Colors.white,
                      fundo: cor,
                      tamanho: 52,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            titulo,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            descricao,
                            style: const TextStyle(
                              color: AppColors.textoSecundario,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Chip(
                      label: Text(selo),
                      labelStyle: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                      backgroundColor: corSelo,
                      side: BorderSide.none,
                      shape: AppRaio.forma,
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: AppRaio.borda,
                  ),
                  child: Column(
                    children: [
                      for (final item in itens)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle, size: 18, color: cor),
                              const SizedBox(width: 8),
                              Expanded(child: Text(item)),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: cor),
                  onPressed: onIniciar,
                  icon: const Icon(Icons.play_arrow),
                  label: Text(textoBotao),
                ),
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Icon(
                  Icons.workspace_premium_outlined,
                  color: AppColors.laranja,
                  size: 20,
                ),
                const SizedBox(width: 6),
                if (realizados == 0)
                  const Expanded(
                    child: Text(
                      'Você ainda não fez este simulado.',
                      style: TextStyle(color: AppColors.textoSecundario),
                    ),
                  )
                else ...[
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: '$rotuloResultado ',
                        children: [
                          TextSpan(
                            text: resultado,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Text(
                    realizados == 1 ? '1 realizado' : '$realizados realizados',
                    style: const TextStyle(color: AppColors.textoSecundario),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
