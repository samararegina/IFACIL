import 'package:app_ifacil/Aluno/widgets/secao_card.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Gráfico de barras simples com a média de acertos de cada dia.
///
/// Feito só com Containers, sem pacote de gráfico.
class DesempenhoSemanalCard extends StatelessWidget {
  const DesempenhoSemanalCard({
    super.key,
    required this.dias,
    required this.totalQuestoes,
    required this.taxaAcerto,
  });

  /// Lista de (dia, porcentagem de 0 a 100). null = dia sem respostas.
  final List<(String, int?)> dias;
  final int totalQuestoes;
  final String taxaAcerto;

  static const _alturaMaxBarra = 100.0;

  @override
  Widget build(BuildContext context) {
    return SecaoCard(
      titulo: 'Desempenho semanal',
      acao: const Text(
        'Últimos 7 dias',
        style: TextStyle(fontSize: 12, color: AppColors.textoSecundario),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Média de acertos (%)',
            style: TextStyle(fontSize: 12, color: AppColors.textoSecundario),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: _alturaMaxBarra + 44,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (dia, valor) in dias)
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          valor == null ? '–' : '$valor',
                          style: const TextStyle(fontSize: 11),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          width: 18,
                          height: _alturaMaxBarra * (valor ?? 0) / 100,
                          decoration: const BoxDecoration(
                            color: AppColors.verde,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(6),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          dia,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textoSecundario,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: AppRaio.borda,
            ),
            child: Row(
              children: [
                _resumo('$totalQuestoes', 'Total de questões', AppColors.texto),
                const SizedBox(height: 32, child: VerticalDivider()),
                _resumo(taxaAcerto, 'Taxa de acerto', AppColors.verde),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _resumo(String valor, String rotulo, Color cor) {
    return Expanded(
      child: Column(
        children: [
          Text(
            valor,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: cor,
            ),
          ),
          Text(
            rotulo,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textoSecundario,
            ),
          ),
        ],
      ),
    );
  }
}
