/// Uma missão diária: responder questões, ler materiais ou os dois.
class MissaoDoDia {
  const MissaoDoDia({this.questoes = 0, this.materiais = 0});

  /// Quantas questões o aluno precisa responder hoje.
  final int questoes;

  /// Quantos materiais o aluno precisa abrir hoje.
  final int materiais;

  /// Pontos extras ao concluir (além dos pontos de cada acerto).
  static const bonus = 20;

  /// Missões que se revezam, uma por dia. Para criar uma missão nova,
  /// é só adicionar nesta lista.
  static const lista = [
    MissaoDoDia(questoes: 10),
    MissaoDoDia(materiais: 2),
    MissaoDoDia(questoes: 5, materiais: 1),
    MissaoDoDia(questoes: 15),
    MissaoDoDia(questoes: 8, materiais: 1),
  ];

  /// Missão de um dia (todos os alunos recebem a mesma no mesmo dia).
  static MissaoDoDia doDia(DateTime data) {
    final diasDesde1970 =
        DateTime.utc(data.year, data.month, data.day).millisecondsSinceEpoch ~/
        Duration.millisecondsPerDay;
    return lista[diasDesde1970 % lista.length];
  }

  /// Total de tarefas (questões + materiais).
  int get total => questoes + materiais;

  /// Texto da missão. Ex.: "Leia 1 material e responda 5 questões".
  String get descricao {
    String plural(int n, String um, String varios) => n == 1 ? um : varios;

    final partes = [
      if (materiais > 0)
        'leia $materiais ${plural(materiais, 'material', 'materiais')}',
      if (questoes > 0)
        'responda $questoes ${plural(questoes, 'questão', 'questões')}',
    ];
    final texto = partes.join(' e ');
    return texto.isEmpty ? '' : texto[0].toUpperCase() + texto.substring(1);
  }
}

/// Andamento da missão de hoje.
class ProgressoMissao {
  const ProgressoMissao({
    required this.missao,
    required this.questoes,
    required this.materiais,
    required this.concluida,
  });

  final MissaoDoDia missao;

  /// Questões respondidas hoje.
  final int questoes;

  /// Materiais abertos hoje.
  final int materiais;

  /// true quando o bônus de hoje já foi recebido.
  final bool concluida;

  /// Tarefas feitas, sem passar do pedido em cada parte.
  int get feitas =>
      (questoes > missao.questoes ? missao.questoes : questoes) +
      (materiais > missao.materiais ? missao.materiais : materiais);

  /// O que ainda falta. Ex.: "Faltam 3 questões e 1 material."
  String get falta {
    final q = missao.questoes - questoes;
    final m = missao.materiais - materiais;
    final partes = [
      if (q > 0) '$q ${q == 1 ? 'questão' : 'questões'}',
      if (m > 0) '$m ${m == 1 ? 'material' : 'materiais'}',
    ];
    if (partes.isEmpty) return '';
    final total = (q > 0 ? q : 0) + (m > 0 ? m : 0);
    return '${total == 1 ? 'Falta' : 'Faltam'} ${partes.join(' e ')}.';
  }
}
