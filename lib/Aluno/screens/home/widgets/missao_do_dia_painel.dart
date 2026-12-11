import 'package:app_ifacil/Aluno/models/missao_do_dia.dart';
import 'package:app_ifacil/Aluno/screens/home/widgets/missao_do_dia_card.dart';
import 'package:app_ifacil/Aluno/services/missao_service.dart';
import 'package:flutter/material.dart';

/// Missão do dia com o andamento real (lido do banco).
class MissaoDoDiaPainel extends StatefulWidget {
  const MissaoDoDiaPainel({super.key});

  @override
  State<MissaoDoDiaPainel> createState() => _MissaoDoDiaPainelState();
}

class _MissaoDoDiaPainelState extends State<MissaoDoDiaPainel> {
  late final Stream<ProgressoMissao> _progresso =
      MissaoService.acompanharMissaoDeHoje();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ProgressoMissao>(
      stream: _progresso,
      builder: (context, snapshot) {
        final progresso =
            snapshot.data ??
            ProgressoMissao(
              missao: MissaoService.missaoDeHoje,
              questoes: 0,
              materiais: 0,
              concluida: false,
            );
        final missao = progresso.missao;

        final String recompensa;
        if (progresso.concluida) {
          recompensa =
              'Missão cumprida! +${MissaoDoDia.bonus} pontos. '
              'Volte amanhã para uma nova.';
        } else if (progresso.feitas >= missao.total) {
          recompensa = 'Missão cumprida!';
        } else {
          recompensa =
              '${progresso.falta} Bônus: +${MissaoDoDia.bonus} pontos.';
        }

        return MissaoDoDiaCard(
          descricao: '${missao.descricao} hoje',
          feitas: progresso.feitas,
          total: missao.total,
          recompensa: recompensa,
        );
      },
    );
  }
}
