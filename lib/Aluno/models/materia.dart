import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Matérias cobradas na prova do IFMA, cada uma com sua cor.
enum Materia {
  matematica('Matemática', AppColors.verde, AppColors.verdeClaro),
  portugues('Português', AppColors.azul, AppColors.azulClaro);

  const Materia(this.nome, this.cor, this.corClara);

  final String nome;
  final Color cor;
  final Color corClara;
}
