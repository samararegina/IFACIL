import 'package:app_ifacil/Aluno/data/dados_mock.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/desempenho_semanal_card.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/meta_semanal_card.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/missao_do_dia_card.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/posicao_ranking_card.dart';
import 'package:app_ifacil/Aluno/screens/shell/aluno_shell.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/atalho_card.dart';
import 'package:app_ifacil/Aluno/widgets/estatistica_tile.dart';
import 'package:app_ifacil/Aluno/widgets/grade_responsiva.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:app_ifacil/Aluno/widgets/secao_card.dart';
import 'package:app_ifacil/core/constants/app_assets.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';
import 'package:app_ifacil/Aluno/utils/dados_usuario.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';

/// Tela inicial (dashboard) do aluno.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const aluno = DadosMock.aluno;
    final textos = Theme.of(context).textTheme;

    return AlunoScaffold(
      // Faixa verde do topo: ícone do IFácil + saudação.
      tituloWidget: Row(
        children: [
          Image.asset(AppAssets.logoIfacil, height: 40),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              'Olá, ${DadosUsuario.primeiroNome}!',
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      actions: [
        // Dias seguidos estudando.
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Chip(
            avatar: const Icon(
              Icons.local_fire_department,
              color: AppColors.laranja,
            ),
            label: Text('${aluno.diasSequencia} dias'),
            labelStyle: const TextStyle(color: AppColors.texto),
            backgroundColor: Colors.white,
            side: BorderSide.none,
            shape: AppRaio.forma,
          ),
        ),
      ],
      body: ResponsiveBody(
        children: [
          const Text(
            'Continue sua jornada de aprendizado',
            style: TextStyle(color: AppColors.textoSecundario),
          ),
          const MissaoDoDiaCard(
            descricao: 'Responda 10 questões',
            feitas: DadosMock.missaoFeitas,
            total: DadosMock.missaoTotal,
            recompensa: '+50 pontos ao concluir',
          ),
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
                  ],
                ),
              );
            },
          ),
          const PosicaoRankingCard(),
          const DesempenhoSemanalCard(
            dias: DadosMock.desempenhoSemanal,
            totalQuestoes: 48,
            taxaAcerto: '68%',
          ),
          const MetaSemanalCard(
            feitas: DadosMock.metaSemanalFeitas,
            total: DadosMock.metaSemanalTotal,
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
