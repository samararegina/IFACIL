import 'package:app_ifacil/Aluno/data/dados_mock.dart';
import 'package:app_ifacil/Aluno/screens/ranking/widgets/podio.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/cabecalho_destaque.dart';
import 'package:app_ifacil/Aluno/widgets/ranking_tile.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:app_ifacil/Aluno/widgets/secao_card.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Ranking geral dos alunos.
class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const aluno = DadosMock.aluno;
    const ranking = DadosMock.ranking;

    return AlunoScaffold(
      titulo: 'Ranking geral',
      body: ResponsiveBody(
        cabecalho: CabecalhoDestaque(
          children: [
            const CircleAvatar(
              radius: 32,
              backgroundColor: Colors.white24,
              child: Icon(Icons.emoji_events, size: 34, color: Colors.white),
            ),
            const SizedBox(height: 8),
            const Text('Sua posição'),
            Text(
              '${aluno.posicaoRanking}º',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w700),
            ),
            Chip(
              label: Text('+${aluno.pontosSemana} pts esta semana'),
              labelStyle: const TextStyle(color: Colors.white),
              backgroundColor: Colors.white24,
              side: BorderSide.none,
              shape: AppRaio.forma,
            ),
          ],
        ),
        children: [
          SecaoCard(
            titulo: 'Pódio',
            child: Podio(top3: ranking.take(3).toList()),
          ),
          SecaoCard(
            titulo: 'Classificação completa',
            child: Column(
              children: [for (final item in ranking) RankingTile(item: item)],
            ),
          ),
          const Card(
            color: AppColors.azulClaro,
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: Icon(Icons.info_outline, color: AppColors.azul),
              title: Text(
                'Como ganhar pontos?',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                'Complete questões (+5 pts cada), faça simulados (+100 pts) '
                'e mantenha sua sequência diária (+20 pts/dia)!',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
