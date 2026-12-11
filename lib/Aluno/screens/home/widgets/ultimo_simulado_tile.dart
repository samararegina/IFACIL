import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:app_ifacil/Aluno/widgets/estatistica_tile.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Quadrinho "Último simulado" do Início: % de acerto e acertos/total.
class UltimoSimuladoTile extends StatefulWidget {
  const UltimoSimuladoTile({super.key});

  @override
  State<UltimoSimuladoTile> createState() => _UltimoSimuladoTileState();
}

class _UltimoSimuladoTileState extends State<UltimoSimuladoTile> {
  late final Stream<ResultadoSimulado?> _ultimo =
      DesempenhoService.acompanharUltimoSimulado();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ResultadoSimulado?>(
      stream: _ultimo,
      builder: (context, snapshot) {
        final resultado = snapshot.data;

        return EstatisticaTile(
          icone: Icons.description_outlined,
          cor: AppColors.vermelho,
          valor: resultado == null
              ? '–'
              : '${(resultado.acertos * 100 / resultado.total).round()}%',
          rotulo: resultado == null
              ? 'Nenhum simulado ainda'
              : 'Último simulado (${resultado.acertos}/${resultado.total})',
        );
      },
    );
  }
}
