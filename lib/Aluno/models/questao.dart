import 'package:app_ifacil/Aluno/models/materia.dart';

/// Uma questão de múltipla escolha.
class Questao {
  const Questao({
    required this.numero,
    required this.materia,
    required this.enunciado,
    required this.alternativas,
    required this.indiceCorreto,
  });

  final int numero;
  final Materia materia;
  final String enunciado;
  final List<String> alternativas;
  final int indiceCorreto;

  /// Letra da alternativa: 0 → A, 1 → B...
  static String letra(int indice) => String.fromCharCode(65 + indice);
}
