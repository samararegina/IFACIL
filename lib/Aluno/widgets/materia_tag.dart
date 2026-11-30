import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Etiqueta pequena com o nome da matéria na cor dela.
class MateriaTag extends StatelessWidget {
  const MateriaTag({super.key, required this.materia});

  final Materia materia;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: materia.corClara,
        borderRadius: AppRaio.borda,
      ),
      child: Text(
        materia.nome,
        style: TextStyle(
          color: materia.cor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
