import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/models/tipo_simulado.dart';
import 'package:app_ifacil/Aluno/screens/simulados/widgets/simulado_card.dart';
import 'package:app_ifacil/Aluno/screens/shell/aluno_shell.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Escolha do tipo de simulado.
class SimuladosScreen extends StatelessWidget {
  const SimuladosScreen({super.key});

  void _iniciar(BuildContext context, TipoSimulado tipo) {
    Navigator.pushNamed(
      context,
      AlunoRoutes.simuladoEmAndamento,
      arguments: tipo,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlunoScaffold(
      titulo: 'Simulados',
      onVoltar: () => AlunoShell.irPara(context, AbaAluno.inicio),
      body: ResponsiveBody(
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
              '40 questões (20 Mat. + 20 Port.)',
              'Tempo limite: 3 horas',
              'Correção automática ao final',
              'Estatísticas detalhadas',
            ],
            textoBotao: 'Iniciar Simulado Real',
            onIniciar: () => _iniciar(context, TipoSimulado.real),
            rotuloResultado: 'Melhor resultado:',
            resultado: '85%',
            realizados: 3,
          ),
          SimuladoCard(
            titulo: TipoSimulado.personalizado.nome,
            descricao: 'Configure seu próprio teste sem pressão de tempo',
            selo: 'FLEXÍVEL',
            corSelo: AppColors.azul,
            cor: AppColors.azul,
            icone: Icons.tune,
            itens: const [
              'Escolha a quantidade de questões',
              'Questões de todas as matérias',
              'Sem limite de tempo',
              'Feedback imediato por questão',
            ],
            textoBotao: 'Criar Simulado Personalizado',
            onIniciar: () => _iniciar(context, TipoSimulado.personalizado),
            rotuloResultado: 'Média geral:',
            resultado: '78%',
            realizados: 12,
          ),
        ],
      ),
    );
  }
}
