import 'package:app_ifacil/Aluno/models/aluno_ranking.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:app_ifacil/Aluno/utils/dados_usuario.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

/// Lê o ranking geral (nó `ranking/` do banco).
class RankingService {
  /// Todos os alunos do ranking, do 1º ao último.
  static Stream<List<AlunoRanking>> acompanharRanking() {
    final meuUid = FirebaseAuth.instance.currentUser?.uid;
    final semana = DesempenhoService.chaveSemana(DateTime.now());

    return FirebaseDatabase.instance.ref('ranking').onValue.map((evento) {
      final linhas = <(String, String, int, int)>[]; // uid, nome, pontos, semana

      for (final filho in evento.snapshot.children) {
        final dados = filho.value;
        if (dados is! Map) continue;

        final semanas = dados['semanas'];
        linhas.add((
          filho.key ?? '',
          dados['nome']?.toString() ?? 'Aluno',
          (dados['pontos'] as num?)?.toInt() ?? 0,
          semanas is Map ? (semanas[semana] as num?)?.toInt() ?? 0 : 0,
        ));
      }

      linhas.sort((a, b) => b.$3.compareTo(a.$3));

      return [
        for (final (i, (uid, nome, pontos, pontosSemana)) in linhas.indexed)
          AlunoRanking(
            posicao: i + 1,
            nome: nome,
            iniciais: DadosUsuario.iniciaisDe(nome),
            pontos: pontos,
            pontosSemana: pontosSemana,
            ehVoce: uid == meuUid,
          ),
      ];
    });
  }

  /// Coloca o aluno logado no ranking, se ele ainda não estiver
  /// (contas criadas antes do ranking existir). Usa os pontos que ele
  /// já tem no desempenho.
  static Future<void> garantirMinhaLinha() async {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) return;

    final banco = FirebaseDatabase.instance.ref();
    final minhaLinha = banco.child('ranking/${usuario.uid}');
    if ((await minhaLinha.get()).exists) return;

    final pontos = await banco
        .child('usuarios/${usuario.uid}/desempenho/pontos')
        .get();
    await minhaLinha.set({
      'nome': DadosUsuario.nome,
      'pontos': (pontos.value as num?)?.toInt() ?? 0,
    });
  }
}
