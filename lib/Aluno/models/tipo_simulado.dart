/// Os dois tipos de simulado.
enum TipoSimulado {
  /// Formato do seletivo do IFMA: 30 questões (15 + 15) com cronômetro.
  /// TODO: confirmar o tempo oficial do seletivo (por enquanto 3 horas).
  real('Simulado Real', Duration(hours: 3)),

  /// O aluno escolhe quantas questões de cada matéria. Sem limite de tempo.
  personalizado('Simulado Personalizado', null);

  const TipoSimulado(this.nome, this.tempoLimite);

  final String nome;
  final Duration? tempoLimite;
}

/// Como montar um simulado: o tipo e quantas questões de cada matéria.
class ConfigSimulado {
  const ConfigSimulado({
    required this.tipo,
    required this.matematica,
    required this.portugues,
  });

  /// Igual ao seletivo do IFMA: 15 de Matemática + 15 de Português.
  static const real = ConfigSimulado(
    tipo: TipoSimulado.real,
    matematica: 15,
    portugues: 15,
  );

  /// Máximo de questões por matéria no Simulado Personalizado.
  static const maximoPorMateria = 30;

  final TipoSimulado tipo;
  final int matematica;
  final int portugues;

  int get total => matematica + portugues;
}
