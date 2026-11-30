import 'package:app_ifacil/Aluno/models/materia.dart';

enum TipoMaterial { pdf, video }

/// Um material de estudo: apostila em PDF ou videoaula.
class MaterialEstudo {
  const MaterialEstudo({
    required this.titulo,
    required this.materia,
    required this.tipo,
    required this.detalhe,
  });

  final String titulo;
  final Materia materia;
  final TipoMaterial tipo;

  /// Ex.: "12 páginas · 2.4 MB" ou "15:30".
  final String detalhe;
}
