import 'package:app_ifacil/Aluno/models/resumo_semanal.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/desempenho_semanal_card.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/dias_seguidos_chip.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/meta_semanal_card.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/missao_do_dia_painel.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/posicao_ranking_card.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/ultimo_simulado_tile.dart';
import 'package:app_ifacil/Aluno/screens/shell/aluno_shell.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/atalho_card.dart';
import 'package:app_ifacil/Aluno/widgets/avatar_usuario.dart';
import 'package:app_ifacil/Aluno/widgets/estatistica_tile.dart';
import 'package:app_ifacil/Aluno/widgets/grade_responsiva.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:app_ifacil/Aluno/widgets/secao_card.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:app_ifacil/Aluno/utils/dados_usuario.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';

/// Tela inicial (dashboard) do aluno.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

    return AlunoScaffold(
      // Faixa verde do topo: foto do aluno + saudação + frase.
      // Alta o bastante para a frase caber inteira em até 2 linhas.
      alturaBarra: 100,
      tituloWidget: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const AvatarUsuario(raio: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Olá, ${DadosUsuario.primeiroNome}!',
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                const Text(
                  'Continue sua jornada de aprendizado',
                  maxLines: 2,
                  softWrap: true,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.3,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        // Dias seguidos estudando.
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: const DiasSeguidosChip(),
        ),
      ],
      body: ResponsiveBody(
        children: [
          const MissaoDoDiaPainel(),
          StreamBuilder<Map<String, dynamic>>(
            stream: DesempenhoService.acompanharResumo(),
            builder: (context, snapshot) {
              final dados = snapshot.data ?? <String, dynamic>{};

              final questoes =
                  (dados['questoesRespondidas'] as num?)?.toInt() ?? 0;
              final acertos = (dados['acertos'] as num?)?.toInt() ?? 0;
              final pontos = (dados['pontos'] as num?)?.toInt() ?? 0;
              final taxa = questoes == 0 ? 0 : (acertos * 100 / questoes).round();

              return SecaoCard(
                titulo: 'Seu progresso',
                child: GradeResponsiva(
                  larguraMaxItem: 140,
                  children: [
                    EstatisticaTile(
                      icone: Icons.trending_up,
                      cor: AppColors.verde,
                      valor: '$taxa%',
                      rotulo: 'Acertos',
                    ),
                    EstatisticaTile(
                      icone: Icons.task_alt,
                      cor: AppColors.azul,
                      valor: '$questoes',
                      rotulo: 'Questões',
                    ),
                    EstatisticaTile(
                      icone: Icons.workspace_premium_outlined,
                      cor: AppColors.laranja,
                      valor: '$pontos',
                      rotulo: 'Pontos',
                    ),
                    const UltimoSimuladoTile(),
                  ],
                ),
              );
            },
          ),
          const PosicaoRankingCard(),
          _ComResumoSemanal(
            builder: (resumo) => DesempenhoSemanalCard(
              dias: resumo.dias,
              totalQuestoes: resumo.totalQuestoes,
              taxaAcerto: '${resumo.taxaAcerto}%',
            ),
          ),
          _ComResumoSemanal(
            builder: (resumo) => MetaSemanalCard(
              feitas: resumo.respondidasNaSemana,
              total: DesempenhoService.metaSemanal,
            ),
          ),
          Text(
            'Continuar estudando',
            style: textos.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          GradeResponsiva(
            larguraMaxItem: 140,
            alturaItem: 110,
            children: [
              AtalhoCard(
                icone: Icons.help_outline,
                cor: AppColors.verde,
                rotulo: 'Questões',
                onTap: () => AlunoShell.irPara(context, AbaAluno.questoes),
              ),
              AtalhoCard(
                icone: Icons.description_outlined,
                cor: AppColors.azul,
                rotulo: 'Simulados',
                onTap: () => AlunoShell.irPara(context, AbaAluno.simulados),
              ),
              AtalhoCard(
                icone: Icons.menu_book_outlined,
                cor: AppColors.vermelho,
                rotulo: 'Materiais',
                onTap: () => AlunoShell.irPara(context, AbaAluno.materiais),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Lê o resumo da semana do banco (gráfico, meta e missão do dia) e
/// monta o card com [builder]. Enquanto carrega, mostra tudo zerado.
class _ComResumoSemanal extends StatefulWidget {
  const _ComResumoSemanal({required this.builder});

  final Widget Function(ResumoSemanal resumo) builder;

  @override
  State<_ComResumoSemanal> createState() => _ComResumoSemanalState();
}

class _ComResumoSemanalState extends State<_ComResumoSemanal> {
  late final Stream<ResumoSemanal> _resumo =
      DesempenhoService.acompanharSemana();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ResumoSemanal>(
      stream: _resumo,
      builder: (context, snapshot) {
        final resumo =
            snapshot.data ?? ResumoSemanal.calcular(const [], DateTime.now());
        return widget.builder(resumo);
      },
    );
  }
}
