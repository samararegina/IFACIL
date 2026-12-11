import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Matérias cobradas na prova do IFMA, cada uma com sua cor.
///
/// No banco, o app do professor grava a matéria no campo `disciplina`
/// com o nome escrito: "Matemática" ou "Português".
enum Materia {
  matematica('Matemática', AppColors.verde, AppColors.verdeClaro),
  portugues('Português', AppColors.azul, AppColors.azulClaro);

  const Materia(this.nome, this.cor, this.corClara);

  final String nome;
  final Color cor;
  final Color corClara;

  /// Converte o texto do banco na matéria. Aceita "Matemática",
  /// "matematica", "MATEMATICA"... (sem diferença de acento ou
  /// maiúscula). Retorna null se não for uma matéria conhecida.
  static Materia? deTexto(String? texto) {
    if (texto == null) return null;
    final procurado = _simplificar(texto);
    for (final materia in Materia.values) {
      if (_simplificar(materia.nome) == procurado ||
          materia.name == procurado) {
        return materia;
      }
    }
    return null;
  }

  /// Minúsculas e sem acentos: "Matemática" → "matematica".
  static String _simplificar(String texto) {
    const comAcento = 'áàâãäéèêëíìîïóòôõöúùûüç';
    const semAcento = 'aaaaaeeeeiiiiooooouuuuc';
    final buffer = StringBuffer();
    for (final letra in texto.trim().toLowerCase().split('')) {
      final i = comAcento.indexOf(letra);
      buffer.write(i == -1 ? letra : semAcento[i]);
    }
    return buffer.toString();
  }
}
