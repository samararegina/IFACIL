import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/Aluno/models/questao.dart';
import 'package:app_ifacil/Aluno/models/tipo_simulado.dart';
import 'package:app_ifacil/Aluno/models/topico.dart';
import 'package:firebase_database/firebase_database.dart';

/// Lê as questões cadastradas pelos professores e as dos seletivos.
class QuestoesService {
  /// Todas as questões do banco. Atualiza sozinho quando o professor
  /// adiciona ou edita uma questão.
  static Stream<List<Questao>> acompanharQuestoes() {
    return FirebaseDatabase.instance.ref('questoes').onValue.map((evento) {
      return [
        for (final filho in evento.snapshot.children)
          ?Questao.doBanco(filho.key ?? '', filho.value),
      ];
    });
  }

  /// Sorteia as questões aprovadas para um simulado, com a quantidade
  /// pedida de cada matéria (Matemática primeiro, depois Português,
  /// como na prova). Se o banco tiver menos, o simulado fica menor.
  static Future<List<Questao>> sortearParaSimulado(
    ConfigSimulado config,
  ) async {
    final snapshot = await FirebaseDatabase.instance.ref('questoes').get();
    final todas = [
      for (final filho in snapshot.children)
        ?Questao.doBanco(filho.key ?? '', filho.value),
    ]..shuffle();

    return [
      ...todas
          .where((q) => q.materia == Materia.matematica)
          .take(config.matematica),
      ...todas
          .where((q) => q.materia == Materia.portugues)
          .take(config.portugues),
    ];
  }

  /// Agrupa as questões por matéria + tópico e conta quantas o aluno
  /// já respondeu em cada grupo.
  static List<Topico> agruparPorTopico(
    List<Questao> questoes,
    Map<String, int> respostas,
  ) {
    final grupos = <String, List<Questao>>{};
    for (final questao in questoes) {
      final chave = '${questao.materia.name}|${questao.topico}';
      grupos.putIfAbsent(chave, () => []).add(questao);
    }

    final topicos = [
      for (final grupo in grupos.values)
        Topico(
          titulo: grupo.first.topico,
          materia: grupo.first.materia,
          total: grupo.length,
          respondidas: grupo.where((q) => respostas.containsKey(q.id)).length,
        ),
    ];

    // Ordem: matéria e depois nome do tópico.
    topicos.sort((a, b) {
      final porMateria = a.materia.index.compareTo(b.materia.index);
      return porMateria != 0 ? porMateria : a.titulo.compareTo(b.titulo);
    });
    return topicos;
  }
}
