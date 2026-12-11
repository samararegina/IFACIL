import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/models/tipo_simulado.dart';
import 'package:app_ifacil/Aluno/screens/simulados/widgets/escolher_quantidades.dart';
import 'package:app_ifacil/Aluno/screens/simulados/widgets/simulado_card.dart';
import 'package:app_ifacil/Aluno/screens/shell/aluno_shell.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Escolha do tipo de simulado, com os resultados do aluno.
class SimuladosScreen extends StatefulWidget {
  const SimuladosScreen({super.key});

  @override
  State<SimuladosScreen> createState() => _SimuladosScreenState();
}

class _SimuladosScreenState extends State<SimuladosScreen> {
  late final Stream<Map<TipoSimulado, EstatisticasSimulado>> _estatisticas =
      DesempenhoService.acompanharEstatisticasSimulados();

  void _iniciar(ConfigSimulado config) {
    Navigator.pushNamed(
      context,
      AlunoRoutes.simuladoEmAndamento,
      arguments: config,
    );
  }

  /// Personalizado: primeiro escolhe as quantidades, depois começa.
  Future<void> _montarPersonalizado() async {
    final config = await escolherQuantidades(context);
    if (config != null && mounted) _iniciar(config);
  }

  @override
  Widget build(BuildContext context) {
    return AlunoScaffold(
      titulo: 'Simulados',
      onVoltar: () => AlunoShell.irPara(context, AbaAluno.inicio),
      body: StreamBuilder<Map<TipoSimulado, EstatisticasSimulado>>(
        stream: _estatisticas,
        builder: (context, snapshot) =>
            _conteudo(snapshot.data ?? const {}),
      ),
    );
  }

  Widget _conteudo(Map<TipoSimulado, EstatisticasSimulado> estatisticas) {
    final real = estatisticas[TipoSimulado.real];
    final personalizado = estatisticas[TipoSimulado.personalizado];

    return ResponsiveBody(
        children: [
          // Dica
          Card(
            color: AppColors.verdeClaro,
            shape: RoundedRectangleBorder(
              borderRadius: AppRaio.borda,
              side: const BorderSide(color: AppColors.verde),
            ),
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lightbulb_outline, color: AppColors.verde),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Dica: ',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(text: 'escolha o '),
                          TextSpan(
                            text: 'Simulado Real',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(
                            text: ' para treinar em condições de prova. '
                                'Use o ',
                          ),
                          TextSpan(
                            text: 'Personalizado',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(
                            text: ' para focar em áreas específicas!',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SimuladoCard(
            titulo: TipoSimulado.real.nome,
            descricao: 'Formato oficial da prova do IFMA com cronômetro',
            selo: 'OFICIAL',
            corSelo: AppColors.vermelho,
            cor: AppColors.verde,
            icone: Icons.timer_outlined,
            itens: const [
              '30 questões (15 de Matemática + 15 de Português), '
                  'como no seletivo',
              'Tempo limite: 3 horas',
              'Correção automática ao final',
              'Vale pontos no 1º Simulado Real do dia',
            ],
            textoBotao: 'Iniciar Simulado Real',
            onIniciar: () => _iniciar(ConfigSimulado.real),
            rotuloResultado: 'Melhor resultado:',
            resultado: '${real?.melhor ?? 0}%',
            realizados: real?.realizados ?? 0,
          ),
          SimuladoCard(
            titulo: TipoSimulado.personalizado.nome,
            descricao: 'Configure seu próprio teste sem pressão de tempo',
            selo: 'FLEXÍVEL',
            corSelo: AppColors.azul,
            cor: AppColors.azul,
            icone: Icons.tune,
            itens: const [
              'Você escolhe quantas questões de cada matéria',
              'Até 30 questões por matéria',
              'Sem limite de tempo',
              'Para treinar: não vale pontos',
            ],
            textoBotao: 'Criar Simulado Personalizado',
            onIniciar: _montarPersonalizado,
            rotuloResultado: 'Média geral:',
            resultado: '${personalizado?.media ?? 0}%',
            realizados: personalizado?.realizados ?? 0,
          ),
        ],
    );
  }
}
