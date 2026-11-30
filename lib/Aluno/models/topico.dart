import 'package:app_ifacil/Aluno/models/materia.dart';

/// Um assunto da lista de questões (ex.: "Frações e Decimais").
class Topico {
  const Topico({
    required this.titulo,
    required this.materia,
    required this.respondidas,
    required this.total,
  });

  final String titulo;
  final Materia materia;
  final int respondidas;
  final int total;

  double get progresso => total == 0 ? 0 : respondidas / total;
  bool get concluido => total > 0 && respondidas >= total;
}
