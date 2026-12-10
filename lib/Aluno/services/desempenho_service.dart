import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class DesempenhoService {
  static Future<void> registrarResposta({
    required String questaoId,
    required String materia,
    required bool acertou,
    required int pontosGanhos,
  }) async {
    final usuario = FirebaseAuth.instance.currentUser;

    if (usuario == null) {
      throw StateError('É necessário estar logado para salvar o desempenho.');
    }

    final alunoRef = FirebaseDatabase.instance.ref('usuarios/${usuario.uid}');
    final respostaRef = alunoRef.child('historicoRespostas').push();
    final chave = respostaRef.key;

    if (chave == null) {
      throw StateError('Não foi possível gerar o registro da resposta.');
    }

    await alunoRef.update({
      'tipo': 'aluno',
      'desempenho/questoesRespondidas': ServerValue.increment(1),
      'desempenho/acertos': ServerValue.increment(acertou ? 1 : 0),
      'desempenho/pontos': ServerValue.increment(pontosGanhos),
      'historicoRespostas/$chave': {
        'questaoId': questaoId,
        'materia': materia,
        'acertou': acertou,
        'pontosGanhos': pontosGanhos,
        'respondidaEm': ServerValue.timestamp,
      },
    });
  }

  static Stream<Map<String, dynamic>> acompanharResumo() {
  final usuario = FirebaseAuth.instance.currentUser;

  if (usuario == null) {
    return Stream.error(
      StateError('É necessário estar logado para consultar o desempenho.'),
    );
  }

  return FirebaseDatabase.instance
      .ref('usuarios/${usuario.uid}/desempenho')
      .onValue
      .map((evento) {
        final valor = evento.snapshot.value;

        if (valor is Map) {
          return valor.map(
            (chave, dado) => MapEntry(chave.toString(), dado),
          );
        }

        return <String, dynamic>{};
      });
}

static Stream<int> acompanharRespostasHoje() {
  final usuario = FirebaseAuth.instance.currentUser;

  if (usuario == null) {
    return Stream<int>.error(
      StateError('É necessário estar logado para consultar o desempenho.'),
    );
  }

  final agora = DateTime.now();
  final inicioHoje = DateTime(agora.year, agora.month, agora.day);
  final inicioAmanha = DateTime(agora.year, agora.month, agora.day + 1);

  return FirebaseDatabase.instance
      .ref('usuarios/${usuario.uid}/historicoRespostas')
      .orderByChild('respondidaEm')
      .startAt(inicioHoje.millisecondsSinceEpoch)
      .endAt(inicioAmanha.millisecondsSinceEpoch - 1)
      .onValue
      .map((evento) => evento.snapshot.children.length);
}
}

