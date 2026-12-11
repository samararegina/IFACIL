import 'dart:async';

import 'package:app_ifacil/Aluno/models/missao_do_dia.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

/// Missão do dia: acompanha o andamento, registra leituras de materiais
/// e dá o bônus de +20 pontos quando o aluno conclui.
class MissaoService {
  static MissaoDoDia get missaoDeHoje => MissaoDoDia.doDia(DateTime.now());

  static int _inicioDeHoje() {
    final agora = DateTime.now();
    return DateTime(agora.year, agora.month, agora.day).millisecondsSinceEpoch;
  }

  /// Marca o material como lido (para sempre) e como lido hoje
  /// (conta para a missão do dia, mesmo se já tinha lido antes).
  static Future<void> registrarLeitura(String materialId) async {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) return;

    final uid = usuario.uid;
    final dia = DesempenhoService.chaveDia(DateTime.now());
    await FirebaseDatabase.instance.ref().update({
      'usuarios/$uid/materiaisLidos/$materialId': ServerValue.timestamp,
      'usuarios/$uid/leituras/$dia/$materialId': ServerValue.timestamp,
    });

    await verificarConclusao();
  }

  /// Se a missão de hoje foi cumprida e o bônus ainda não foi dado,
  /// soma +20 pontos (uma vez por dia).
  static Future<void> verificarConclusao() async {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) return;

    final uid = usuario.uid;
    final banco = FirebaseDatabase.instance.ref();
    final dia = DesempenhoService.chaveDia(DateTime.now());
    final missao = missaoDeHoje;

    if ((await banco.child('usuarios/$uid/missoes/$dia').get()).exists) return;

    final respostasHoje = await banco
        .child('usuarios/$uid/historicoRespostas')
        .orderByChild('respondidaEm')
        .startAt(_inicioDeHoje())
        .get();
    final leiturasHoje = await banco.child('usuarios/$uid/leituras/$dia').get();

    final cumpriu =
        respostasHoje.children.length >= missao.questoes &&
        leiturasHoje.children.length >= missao.materiais;
    if (!cumpriu) return;

    await banco.update({
      'usuarios/$uid/missoes/$dia': {
        'pontos': MissaoDoDia.bonus,
        'concluidaEm': ServerValue.timestamp,
      },
      ...DesempenhoService.caminhosDePontos(uid, MissaoDoDia.bonus),
    });
  }

  /// Andamento da missão de hoje, atualizado em tempo real.
  static Stream<ProgressoMissao> acompanharMissaoDeHoje() {
    final missao = missaoDeHoje;
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) {
      return Stream.value(
        ProgressoMissao(
          missao: missao,
          questoes: 0,
          materiais: 0,
          concluida: false,
        ),
      );
    }

    final base = FirebaseDatabase.instance.ref('usuarios/${usuario.uid}');
    final dia = DesempenhoService.chaveDia(DateTime.now());

    var questoes = 0;
    var materiais = 0;
    var concluida = false;
    final assinaturas = <StreamSubscription<DatabaseEvent>>[];
    late final StreamController<ProgressoMissao> saida;

    void emitir() => saida.add(
      ProgressoMissao(
        missao: missao,
        questoes: questoes,
        materiais: materiais,
        concluida: concluida,
      ),
    );

    // Junta três leituras do banco em um só fluxo.
    saida = StreamController<ProgressoMissao>(
      onListen: () {
        assinaturas.addAll([
          base
              .child('historicoRespostas')
              .orderByChild('respondidaEm')
              .startAt(_inicioDeHoje())
              .onValue
              .listen((e) {
                questoes = e.snapshot.children.length;
                emitir();
              }, onError: saida.addError),
          base.child('leituras/$dia').onValue.listen((e) {
            materiais = e.snapshot.children.length;
            emitir();
          }, onError: saida.addError),
          base.child('missoes/$dia').onValue.listen((e) {
            concluida = e.snapshot.exists;
            emitir();
          }, onError: saida.addError),
        ]);
      },
      onCancel: () async {
        for (final assinatura in assinaturas) {
          await assinatura.cancel();
        }
      },
    );

    return saida.stream;
  }
}
