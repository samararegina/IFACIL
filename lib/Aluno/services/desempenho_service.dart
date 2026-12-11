import 'package:app_ifacil/Aluno/models/resumo_semanal.dart';
import 'package:app_ifacil/Aluno/models/tipo_simulado.dart';
import 'package:app_ifacil/Aluno/services/missao_service.dart';
import 'package:app_ifacil/Aluno/utils/dados_usuario.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

/// Resultado do simulado salvo no banco.
typedef ResultadoSimulado = ({int acertos, int total, int pontos});

/// Resumo dos simulados de um tipo (porcentagens de 0 a 100).
class EstatisticasSimulado {
  const EstatisticasSimulado({
    required this.realizados,
    required this.melhor,
    required this.media,
  });

  final int realizados;
  final int melhor;
  final int media;
}

/// Salva e lê o desempenho do aluno logado.
///
/// Como o aluno ganha pontos:
/// - cada questão acertada: +[pontosPorAcerto] (só a 1ª resposta conta);
/// - missão do dia concluída: +20 (MissaoDoDia.bonus), 1 vez por dia;
/// - Simulado Real: +[pontosPorAcerto] por acerto, 1 vez por dia.
class DesempenhoService {
  /// Meta padrão de questões por semana.
  static const metaSemanal = 100;

  /// Pontos por questão acertada (questões e Simulado Real).
  static const pontosPorAcerto = 5;

  /// Chave de um dia no banco (ex.: "2026-12-10").
  static String chaveDia(DateTime data) {
    String dois(int n) => n.toString().padLeft(2, '0');
    return '${data.year}-${dois(data.month)}-${dois(data.day)}';
  }

  /// Chave da semana usada no ranking: a data da segunda-feira
  /// (ex.: "2026-12-07").
  static String chaveSemana(DateTime data) =>
      chaveDia(ResumoSemanal.inicioDaSemana(data));

  /// Caminhos do banco que somam [pontos] ao aluno: no desempenho e no
  /// ranking (total e semana). Use dentro de um `update`.
  static Map<String, Object?> caminhosDePontos(String uid, int pontos) => {
    'usuarios/$uid/desempenho/pontos': ServerValue.increment(pontos),
    'ranking/$uid/nome': DadosUsuario.nome,
    'ranking/$uid/pontos': ServerValue.increment(pontos),
    'ranking/$uid/semanas/${chaveSemana(DateTime.now())}': ServerValue.increment(
      pontos,
    ),
  };

  static User _usuarioLogado() {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) {
      throw StateError('É necessário estar logado para salvar o desempenho.');
    }
    return usuario;
  }

  /// Salva a resposta de uma questão.
  ///
  /// Só a **primeira** resposta de cada questão conta (pontos, acertos,
  /// gráfico e ranking). Retorna false se a questão já tinha sido
  /// respondida antes.
  static Future<bool> registrarResposta({
    required String questaoId,
    required String materia,
    required int alternativa,
    required bool acertou,
    required int pontosGanhos,
  }) async {
    final usuario = _usuarioLogado();
    final banco = FirebaseDatabase.instance.ref();
    final uid = usuario.uid;

    final anterior = await banco.child('usuarios/$uid/respostas/$questaoId').get();
    if (anterior.exists) return false;

    final chave = banco.child('usuarios/$uid/historicoRespostas').push().key;
    if (chave == null) {
      throw StateError('Não foi possível gerar o registro da resposta.');
    }

    // Tudo é gravado de uma vez: ou salva tudo, ou nada.
    await banco.update({
      // Totais do aluno
      'usuarios/$uid/desempenho/questoesRespondidas': ServerValue.increment(1),
      'usuarios/$uid/desempenho/acertos': ServerValue.increment(acertou ? 1 : 0),

      // Resposta desta questão (para não contar duas vezes e para
      // mostrar a questão como já respondida).
      'usuarios/$uid/respostas/$questaoId': {
        'alternativa': alternativa,
        'acertou': acertou,
        'respondidaEm': ServerValue.timestamp,
      },

      // Histórico (usado no gráfico da semana, meta e missão do dia)
      'usuarios/$uid/historicoRespostas/$chave': {
        'questaoId': questaoId,
        'materia': materia,
        'acertou': acertou,
        'pontosGanhos': pontosGanhos,
        'respondidaEm': ServerValue.timestamp,
      },

      // Pontos no desempenho e no ranking público
      ...caminhosDePontos(uid, pontosGanhos),
    });

    // Pode ter completado a missão do dia.
    await MissaoService.verificarConclusao();
    return true;
  }

  /// Salva o resultado de um simulado e soma os pontos, se valer.
  ///
  /// Só o Simulado Real vale pontos, e só o primeiro do dia.
  /// Retorna se valeu pontos e quantos.
  static Future<({bool valeu, int pontos})> registrarSimulado({
    required TipoSimulado tipo,
    required int acertos,
    required int total,
  }) async {
    final usuario = _usuarioLogado();
    final banco = FirebaseDatabase.instance.ref();
    final uid = usuario.uid;
    final dia = chaveDia(DateTime.now());

    var valeu = false;
    if (tipo == TipoSimulado.real) {
      final jaPontuou = await banco
          .child('usuarios/$uid/simuladosPontuados/$dia')
          .get();
      valeu = !jaPontuou.exists;
    }
    final pontos = valeu ? acertos * pontosPorAcerto : 0;

    final chave = banco.child('usuarios/$uid/simulados').push().key;
    if (chave == null) {
      throw StateError('Não foi possível gerar o registro do simulado.');
    }

    final resultado = {
      'tipo': tipo.name,
      'acertos': acertos,
      'total': total,
      'pontosGanhos': pontos,
      'feitoEm': ServerValue.timestamp,
    };

    await banco.update({
      'usuarios/$uid/simulados/$chave': resultado,
      'usuarios/$uid/ultimoSimulado': resultado,
      if (valeu) 'usuarios/$uid/simuladosPontuados/$dia': true,
      if (pontos > 0) ...caminhosDePontos(uid, pontos),
    });

    return (valeu: valeu, pontos: pontos);
  }

  /// Números dos simulados feitos, separados por tipo.
  static Stream<Map<TipoSimulado, EstatisticasSimulado>>
  acompanharEstatisticasSimulados() {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) return Stream.value(const {});

    return FirebaseDatabase.instance
        .ref('usuarios/${usuario.uid}/simulados')
        .onValue
        .map((evento) {
          final porcentagens = <TipoSimulado, List<int>>{};
          for (final filho in evento.snapshot.children) {
            final dados = filho.value;
            if (dados is! Map) continue;
            final total = (dados['total'] as num?)?.toInt() ?? 0;
            if (total == 0) continue;
            final acertos = (dados['acertos'] as num?)?.toInt() ?? 0;
            final tipo = dados['tipo'] == TipoSimulado.real.name
                ? TipoSimulado.real
                : TipoSimulado.personalizado;
            porcentagens
                .putIfAbsent(tipo, () => [])
                .add((acertos * 100 / total).round());
          }
          return {
            for (final MapEntry(key: tipo, value: lista)
                in porcentagens.entries)
              tipo: EstatisticasSimulado(
                realizados: lista.length,
                melhor: lista.reduce((a, b) => a > b ? a : b),
                media: (lista.reduce((a, b) => a + b) / lista.length).round(),
              ),
          };
        });
  }

  /// Resultado do último simulado feito (null se nunca fez).
  static Stream<ResultadoSimulado?> acompanharUltimoSimulado() {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) return Stream.value(null);

    return FirebaseDatabase.instance
        .ref('usuarios/${usuario.uid}/ultimoSimulado')
        .onValue
        .map((evento) {
          final dados = evento.snapshot.value;
          if (dados is! Map) return null;
          final total = (dados['total'] as num?)?.toInt() ?? 0;
          if (total == 0) return null;
          return (
            acertos: (dados['acertos'] as num?)?.toInt() ?? 0,
            total: total,
            pontos: (dados['pontosGanhos'] as num?)?.toInt() ?? 0,
          );
        });
  }

  /// Respostas já dadas pelo aluno: id da questão → alternativa escolhida.
  static Stream<Map<String, int>> acompanharRespostas() {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) return Stream.value(const {});

    return FirebaseDatabase.instance
        .ref('usuarios/${usuario.uid}/respostas')
        .onValue
        .map((evento) {
          final respostas = <String, int>{};
          for (final filho in evento.snapshot.children) {
            final dados = filho.value;
            final chave = filho.key;
            if (chave == null || dados is! Map) continue;
            respostas[chave] = (dados['alternativa'] as num?)?.toInt() ?? -1;
          }
          return respostas;
        });
  }

  /// Totais do aluno (questões respondidas, acertos e pontos).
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
            return valor.map((chave, dado) => MapEntry(chave.toString(), dado));
          }

          return <String, dynamic>{};
        });
  }

  /// Quantas questões o aluno respondeu hoje.
  static Stream<int> acompanharRespostasHoje() {
    return acompanharSemana().map((resumo) => resumo.respondidasHoje);
  }

  /// Dias seguidos em que o aluno respondeu pelo menos uma questão.
  /// Conta até hoje (ou até ontem, se ainda não respondeu hoje).
  /// Olha no máximo os últimos 90 dias.
  static Stream<int> acompanharDiasSeguidos() {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) return Stream.value(0);

    final agora = DateTime.now();
    final inicio = DateTime(agora.year, agora.month, agora.day - 90);

    return FirebaseDatabase.instance
        .ref('usuarios/${usuario.uid}/historicoRespostas')
        .orderByChild('respondidaEm')
        .startAt(inicio.millisecondsSinceEpoch)
        .onValue
        .map((evento) {
          final datas = <DateTime>[];
          for (final filho in evento.snapshot.children) {
            final dados = filho.value;
            if (dados is! Map) continue;
            final quando = (dados['respondidaEm'] as num?)?.toInt();
            if (quando != null) {
              datas.add(DateTime.fromMillisecondsSinceEpoch(quando));
            }
          }
          return calcularDiasSeguidos(datas, DateTime.now());
        });
  }

  static int calcularDiasSeguidos(List<DateTime> datas, DateTime agora) {
    String chave(DateTime d) => '${d.year}-${d.month}-${d.day}';
    final dias = {for (final data in datas) chave(data)};

    var dia = DateTime(agora.year, agora.month, agora.day);
    if (!dias.contains(chave(dia))) {
      dia = DateTime(dia.year, dia.month, dia.day - 1); // ainda não estudou hoje
    }

    var seguidos = 0;
    while (dias.contains(chave(dia))) {
      seguidos++;
      dia = DateTime(dia.year, dia.month, dia.day - 1);
    }
    return seguidos;
  }

  /// Gráfico dos últimos 7 dias, meta semanal e respostas de hoje.
  static Stream<ResumoSemanal> acompanharSemana() {
    final usuario = FirebaseAuth.instance.currentUser;

    if (usuario == null) {
      return Stream.error(
        StateError('É necessário estar logado para consultar o desempenho.'),
      );
    }

    final inicio = ResumoSemanal.inicioUltimos7Dias(DateTime.now());

    return FirebaseDatabase.instance
        .ref('usuarios/${usuario.uid}/historicoRespostas')
        .orderByChild('respondidaEm')
        .startAt(inicio.millisecondsSinceEpoch)
        .onValue
        .map((evento) {
          final respostas = <RespostaHistorico>[];
          for (final filho in evento.snapshot.children) {
            final dados = filho.value;
            if (dados is! Map) continue;
            final quando = (dados['respondidaEm'] as num?)?.toInt();
            if (quando == null) continue;
            respostas.add(
              RespostaHistorico(
                acertou: dados['acertou'] == true,
                respondidaEm: DateTime.fromMillisecondsSinceEpoch(quando),
              ),
            );
          }
          return ResumoSemanal.calcular(respostas, DateTime.now());
        });
  }
}
