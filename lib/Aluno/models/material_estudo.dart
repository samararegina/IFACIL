import 'package:app_ifacil/Aluno/models/materia.dart';

/// `arquivo` = PDF, documento ou link do Drive; `video` = videoaula.
enum TipoMaterial { arquivo, video }

/// Um material de estudo cadastrado por um professor.
///
/// No banco fica em `materiais/{id}`, no formato gravado pelo app do
/// professor (veja BANCO_DE_DADOS.md).
class MaterialEstudo {
  const MaterialEstudo({
    required this.id,
    required this.titulo,
    required this.materia,
    required this.tipo,
    required this.url,
    this.videoUrl = '',
    this.descricao = '',
    this.autorNome = '',
    this.data = 0,
  });

  final String id;
  final String titulo;
  final Materia materia;
  final TipoMaterial tipo;

  /// Link do arquivo ou do vídeo.
  final String url;

  /// Link opcional de um vídeo de apoio (ex.: YouTube), além do material
  /// principal. Vazio quando o professor não cadastrou.
  final String videoUrl;

  /// true se o material tem um vídeo de apoio.
  bool get temVideoApoio => videoUrl.isNotEmpty;

  /// Texto opcional escrito pelo professor.
  final String descricao;

  /// Nome do professor que cadastrou.
  final String autorNome;

  /// Data de cadastro em milissegundos (para mostrar os mais novos primeiro).
  final int data;

  /// Cria o material a partir do que veio do banco.
  /// Retorna null se faltar algum dado obrigatório.
  static MaterialEstudo? doBanco(String id, Object? dados) {
    if (dados is! Map) return null;

    final materia = Materia.deTexto(dados['disciplina']?.toString());
    final titulo = dados['titulo']?.toString().trim() ?? '';
    final url = dados['url']?.toString().trim() ?? '';
    if (materia == null || titulo.isEmpty || url.isEmpty) return null;

    return MaterialEstudo(
      id: id,
      titulo: titulo,
      materia: materia,
      tipo: dados['tipo'] == 'video' ? TipoMaterial.video : TipoMaterial.arquivo,
      url: url,
      videoUrl: dados['videoUrl']?.toString().trim() ?? '',
      descricao: dados['descricao']?.toString().trim() ?? '',
      autorNome: dados['autorNome']?.toString().trim() ?? '',
      data: (dados['data'] as num?)?.toInt() ?? 0,
    );
  }
}
