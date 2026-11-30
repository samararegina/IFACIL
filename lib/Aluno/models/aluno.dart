/// Dados do aluno logado.
class Aluno {
  const Aluno({
    required this.nome,
    required this.iniciais,
    required this.email,
    required this.turma,
    required this.membroDesde,
    required this.questoesRespondidas,
    required this.pontos,
    required this.taxaAcerto,
    required this.diasSequencia,
    required this.posicaoRanking,
    required this.pontosSemana,
  });

  final String nome;
  final String iniciais;
  final String email;
  final String turma;
  final String membroDesde;
  final int questoesRespondidas;
  final int pontos;

  /// De 0 a 1 (ex.: 0.68 = 68%).
  final double taxaAcerto;
  final int diasSequencia;
  final int posicaoRanking;
  final int pontosSemana;

  String get primeiroNome => nome.split(' ').first;
}
