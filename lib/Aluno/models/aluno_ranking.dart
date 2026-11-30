/// Uma linha do ranking geral.
class AlunoRanking {
  const AlunoRanking({
    required this.posicao,
    required this.nome,
    required this.iniciais,
    required this.pontos,
    required this.pontosSemana,
    this.ehVoce = false,
  });

  final int posicao;
  final String nome;
  final String iniciais;
  final int pontos;
  final int pontosSemana;

  /// true na linha do aluno logado (fica destacada).
  final bool ehVoce;
}
