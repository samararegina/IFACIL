/// Uma resposta do histórico do aluno (só o que os cálculos precisam).
class RespostaHistorico {
  const RespostaHistorico({required this.acertou, required this.respondidaEm});

  final bool acertou;
  final DateTime respondidaEm;
}

/// Números da semana do aluno, calculados a partir do histórico:
/// gráfico dos últimos 7 dias, meta semanal e missão do dia.
class ResumoSemanal {
  const ResumoSemanal({
    required this.dias,
    required this.totalQuestoes,
    required this.acertos,
    required this.respondidasHoje,
    required this.respondidasNaSemana,
  });

  /// Últimos 7 dias, do mais antigo até hoje: (dia, % de acerto).
  /// A porcentagem é null nos dias sem nenhuma resposta.
  final List<(String, int?)> dias;

  /// Questões respondidas nos últimos 7 dias.
  final int totalQuestoes;

  /// Acertos nos últimos 7 dias.
  final int acertos;

  final int respondidasHoje;

  /// Respondidas desde segunda-feira (usada na meta semanal).
  final int respondidasNaSemana;

  /// Porcentagem de acerto nos últimos 7 dias (0 a 100).
  int get taxaAcerto =>
      totalQuestoes == 0 ? 0 : (acertos * 100 / totalQuestoes).round();

  static const _nomesDias = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];

  /// Início do dia que fica 6 dias antes de hoje (começo do gráfico).
  static DateTime inicioUltimos7Dias(DateTime agora) =>
      DateTime(agora.year, agora.month, agora.day - 6);

  /// Segunda-feira da semana de [data], à meia-noite.
  static DateTime inicioDaSemana(DateTime data) =>
      DateTime(data.year, data.month, data.day - (data.weekday - 1));

  factory ResumoSemanal.calcular(
    List<RespostaHistorico> respostas,
    DateTime agora,
  ) {
    final hoje = DateTime(agora.year, agora.month, agora.day);
    final segunda = inicioDaSemana(agora);

    bool mesmoDia(DateTime a, DateTime b) =>
        a.year == b.year && a.month == b.month && a.day == b.day;

    final dias = <(String, int?)>[];
    for (var i = 6; i >= 0; i--) {
      final dia = DateTime(hoje.year, hoje.month, hoje.day - i);
      final doDia = respostas.where((r) => mesmoDia(r.respondidaEm, dia));
      final total = doDia.length;
      final certas = doDia.where((r) => r.acertou).length;
      dias.add((
        _nomesDias[dia.weekday - 1],
        total == 0 ? null : (certas * 100 / total).round(),
      ));
    }

    return ResumoSemanal(
      dias: dias,
      totalQuestoes: respostas.length,
      acertos: respostas.where((r) => r.acertou).length,
      respondidasHoje: respostas
          .where((r) => mesmoDia(r.respondidaEm, hoje))
          .length,
      respondidasNaSemana: respostas
          .where((r) => !r.respondidaEm.isBefore(segunda))
          .length,
    );
  }
}
