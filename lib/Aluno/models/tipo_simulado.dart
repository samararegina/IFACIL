/// Os dois tipos de simulado.
enum TipoSimulado {
  /// Formato oficial: 40 questões e 3 horas.
  real('Simulado Real', 40, Duration(hours: 3)),

  /// Sem limite de tempo.
  personalizado('Simulado Personalizado', 10, null);

  const TipoSimulado(this.nome, this.totalQuestoes, this.tempoLimite);

  final String nome;
  final int totalQuestoes;
  final Duration? tempoLimite;
}
