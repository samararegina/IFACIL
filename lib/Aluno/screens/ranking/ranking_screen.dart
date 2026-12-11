import 'package:app_ifacil/Aluno/models/aluno_ranking.dart';
import 'package:app_ifacil/Aluno/models/missao_do_dia.dart';
import 'package:app_ifacil/Aluno/screens/ranking/widgets/podio.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:app_ifacil/Aluno/services/ranking_service.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/cabecalho_destaque.dart';
import 'package:app_ifacil/Aluno/widgets/estados.dart';
import 'package:app_ifacil/Aluno/widgets/icone_destaque.dart';
import 'package:app_ifacil/Aluno/widgets/ranking_tile.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:app_ifacil/Aluno/widgets/secao_card.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Ranking geral: posição do aluno, pódio, classificação completa e
/// como ganhar pontos. Lido do banco e atualizado em tempo real.
class RankingScreen extends StatefulWidget {
  const RankingScreen({super.key});

  @override
  State<RankingScreen> createState() => _RankingScreenState();
}

class _RankingScreenState extends State<RankingScreen> {
  late final Stream<List<AlunoRanking>> _ranking =
      RankingService.acompanharRanking();

  @override
  Widget build(BuildContext context) {
    return AlunoScaffold(
      titulo: 'Ranking geral',
      body: StreamBuilder<List<AlunoRanking>>(
        stream: _ranking,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            debugPrint('Erro ao carregar o ranking: ${snapshot.error}');
          }

          final ranking = snapshot.data ?? const <AlunoRanking>[];
          final eu = ranking.where((item) => item.ehVoce).firstOrNull;

          return ResponsiveBody(
            cabecalho: _Cabecalho(
              eu: eu,
              carregando: !snapshot.hasData && !snapshot.hasError,
            ),
            children: [
              if (snapshot.hasError)
                EstadoVazio.erro(detalhe: snapshot.error)
              else if (!snapshot.hasData)
                const Carregando()
              else ...[
                // 1. Pódio do momento
                SecaoCard(
                  titulo: 'Pódio',
                  child: Podio(top3: ranking.take(3).toList()),
                ),
                // 2. Todos os alunos
                SecaoCard(
                  titulo: 'Classificação completa',
                  child: ranking.isEmpty
                      ? const EstadoVazio(
                          icone: Icons.emoji_events_outlined,
                          mensagem: 'Ninguém pontuou ainda. Seja o primeiro!',
                        )
                      : Column(
                          children: [
                            for (final item in ranking)
                              RankingTile(item: item),
                          ],
                        ),
                ),
              ],
              // 3. Como ganhar pontos
              const _ComoGanharPontos(),
            ],
          );
        },
      ),
    );
  }
}

/// Faixa verde com a posição e os pontos do aluno logado.
class _Cabecalho extends StatelessWidget {
  const _Cabecalho({required this.eu, required this.carregando});

  /// null quando o aluno ainda não está no ranking.
  final AlunoRanking? eu;
  final bool carregando;

  @override
  Widget build(BuildContext context) {
    final eu = this.eu;

    final String resumo;
    if (carregando) {
      resumo = 'Carregando...';
    } else if (eu == null) {
      resumo = 'Responda questões para entrar no ranking';
    } else {
      resumo = '${eu.pontos} pontos · +${eu.pontosSemana} esta semana';
    }

    return CabecalhoDestaque(
      children: [
        const CircleAvatar(
          radius: 32,
          backgroundColor: Colors.white24,
          child: Icon(Icons.emoji_events, size: 34, color: Colors.white),
        ),
        const SizedBox(height: 8),
        const Text('Sua posição'),
        Text(
          eu == null ? '–' : '${eu.posicao}º',
          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        // "Pílula" com os pontos (Container, para o texto ficar visível
        // sobre o verde).
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: const BoxDecoration(
            color: Colors.white24,
            borderRadius: AppRaio.borda,
          ),
          child: Text(
            resumo,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

/// Card que explica como o aluno sobe no ranking.
class _ComoGanharPontos extends StatelessWidget {
  const _ComoGanharPontos();

  @override
  Widget build(BuildContext context) {
    const pontos = DesempenhoService.pontosPorAcerto;

    return const Card(
      color: AppColors.azulClaro,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                IconeDestaque(
                  icone: Icons.info_outline,
                  cor: AppColors.azul,
                  fundo: Colors.white,
                  tamanho: 36,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Como ganhar pontos?',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            _Regra(
              icone: Icons.check_circle_outline,
              texto: 'Cada questão acertada: +$pontos pontos '
                  '(só a 1ª resposta de cada questão conta).',
            ),
            _Regra(
              icone: Icons.track_changes,
              texto: 'Missão do dia concluída: +${MissaoDoDia.bonus} pontos '
                  'extras, uma vez por dia.',
            ),
            _Regra(
              icone: Icons.timer_outlined,
              texto: 'Simulado Real: +$pontos pontos por acerto, '
                  'no 1º Simulado Real do dia.',
            ),
            _Regra(
              icone: Icons.calendar_today_outlined,
              texto: 'Os pontos "esta semana" voltam a zero toda segunda-feira.',
            ),
          ],
        ),
      ),
    );
  }
}

class _Regra extends StatelessWidget {
  const _Regra({required this.icone, required this.texto});

  final IconData icone;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icone, size: 18, color: AppColors.azul),
          const SizedBox(width: 8),
          Expanded(child: Text(texto)),
        ],
      ),
    );
  }
}
