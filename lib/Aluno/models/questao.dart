import 'package:app_ifacil/Aluno/models/materia.dart';

/// De onde veio a questão.
enum OrigemQuestao {
  /// Cadastrada por um professor no app do professor.
  professor,

  /// Tirada de um seletivo anterior do IFMA.
  seletivo,
}

/// Uma questão de múltipla escolha.
///
/// No banco fica em `questoes/{id}`, no formato gravado pelo app do
/// professor (veja BANCO_DE_DADOS.md). O aluno só vê as questões com
/// `status: "aprovada"`.
class Questao {
  const Questao({
    required this.id,
    required this.materia,
    required this.topico,
    required this.enunciado,
    required this.alternativas,
    required this.indiceCorreto,
    this.explicacao = '',
    this.origem = OrigemQuestao.professor,
    this.ano,
    this.numero,
  });

  final String id;
  final Materia materia;

  /// Assunto usado para agrupar na lista (ex.: "Frações e Decimais").
  final String topico;
  final String enunciado;
  final List<String> alternativas;
  final int indiceCorreto;

  /// Explicação da resposta (opcional), mostrada depois de responder.
  final String explicacao;
  final OrigemQuestao origem;

  /// Ano do seletivo (só para questões de seletivo).
  final int? ano;

  /// Número da questão na prova original (só para questões de seletivo).
  final int? numero;

  /// Texto pequeno que aparece em cima da questão.
  String get referencia {
    if (origem == OrigemQuestao.professor) return 'Questão do professor';
    final partes = [
      'Seletivo IFMA${ano == null ? '' : ' $ano'}',
      if (numero != null) 'Questão $numero',
    ];
    return partes.join(' · ');
  }

  /// Letra da alternativa: 0 → A, 1 → B...
  static String letra(int indice) => String.fromCharCode(65 + indice);

  /// Cria a questão a partir do que veio do banco.
  /// Retorna null se a questão não estiver aprovada ou se faltar algum
  /// dado obrigatório (a questão é ignorada).
  static Questao? doBanco(String id, Object? dados) {
    if (dados is! Map) return null;

    // Questões em revisão ou recusadas não aparecem para o aluno.
    final status = dados['status']?.toString();
    if (status != null && status != 'aprovada') return null;

    final materia = Materia.deTexto(dados['disciplina']?.toString());
    final enunciado = dados['enunciado']?.toString().trim() ?? '';
    final alternativas = _lerLista(dados['alternativas']);
    final correta = (dados['indiceCorreta'] as num?)?.toInt();

    if (materia == null || correta == null) return null;
    if (enunciado.isEmpty || alternativas.length < 2) return null;
    if (correta < 0 || correta >= alternativas.length) return null;

    final origem = dados['origem'] == 'seletivo'
        ? OrigemQuestao.seletivo
        : OrigemQuestao.professor;
    final ano = (dados['ano'] as num?)?.toInt();

    // Sem tópico: questões de seletivo ficam agrupadas pela prova.
    var topico = dados['assunto']?.toString().trim() ?? '';
    if (topico.isEmpty) {
      topico = origem == OrigemQuestao.seletivo
          ? 'Seletivo IFMA${ano == null ? '' : ' $ano'}'
          : 'Geral';
    }

    return Questao(
      id: id,
      materia: materia,
      topico: topico,
      enunciado: enunciado,
      alternativas: alternativas,
      indiceCorreto: correta,
      explicacao: dados['explicacao']?.toString().trim() ?? '',
      origem: origem,
      ano: ano,
      numero: (dados['numero'] as num?)?.toInt(),
    );
  }

  /// O Firebase pode devolver uma lista como List ou como Map
  /// ({"0": ..., "1": ...}). Aqui aceitamos os dois jeitos.
  static List<String> _lerLista(Object? valor) {
    if (valor is List) {
      return [
        for (final item in valor)
          if (item != null) item.toString(),
      ];
    }
    if (valor is Map) {
      final chaves = valor.keys.map((k) => k.toString()).toList()..sort();
      return [for (final chave in chaves) valor[chave].toString()];
    }
    return const [];
  }
}
