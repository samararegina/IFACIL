import 'package:app_ifacil/Aluno/models/aluno.dart';
import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/Aluno/models/questao.dart';

/// Dados de exemplo do que ainda não vem do banco: alguns dados do
/// perfil (turma, membro desde, dias seguidos) e as questões do simulado.
abstract final class DadosMock {
  static const aluno = Aluno(
    nome: 'João Silva',
    iniciais: 'JS',
    email: 'joao.silva@email.com',
    turma: 'Estudante IFMA 2025',
    membroDesde: 'Janeiro 2024',
    questoesRespondidas: 234,
    pontos: 2100,
    taxaAcerto: 0.68,
    diasSequencia: 7,
    posicaoRanking: 4,
    pontosSemana: 60,
  );

  // ---------------------------------------------------------------- Questões

  /// Usadas só no simulado por enquanto. As telas de Questões já leem
  /// do banco (QuestoesService).
  static const questoes = [
    Questao(
      id: 'exemplo_101',
      topico: 'Expressões Numéricas',
      materia: Materia.matematica,
      enunciado: 'Qual é o resultado da expressão: (8 + 2) × 5 - 12 ÷ 3?',
      alternativas: ['46', '48', '50', '52'],
      indiceCorreto: 0,
    ),
    Questao(
      id: 'exemplo_102',
      topico: 'Frações e Decimais',
      materia: Materia.matematica,
      enunciado: 'Qual é o resultado da soma de 3/4 + 1/2?',
      alternativas: ['5/4 (ou 1 1/4)', '4/6 (ou 2/3)', '5/6', '7/8'],
      indiceCorreto: 0,
    ),
    Questao(
      id: 'exemplo_103',
      topico: 'Interpretação de Texto',
      materia: Materia.portugues,
      enunciado:
          'De acordo com o texto, qual é a ideia principal sobre a educação?',
      alternativas: [
        'A educação é importante apenas para o mercado de trabalho.',
        'A educação é um instrumento de transformação social.',
        'O conhecimento é menos importante que os valores.',
        'A educação serve apenas para construir caráter.',
      ],
      indiceCorreto: 1,
    ),
    Questao(
      id: 'exemplo_104',
      topico: 'Geometria Plana',
      materia: Materia.matematica,
      enunciado:
          'Um triângulo tem ângulos internos medindo 45°, 60° e x°. '
          'Qual é o valor de x?',
      alternativas: ['75°', '85°', '90°', '65°'],
      indiceCorreto: 0,
    ),
    Questao(
      id: 'exemplo_105',
      topico: 'Acentuação',
      materia: Materia.portugues,
      enunciado:
          'Assinale a alternativa em que todas as palavras estão '
          'acentuadas corretamente:',
      alternativas: [
        'Saúde, hífen, café',
        'Rubrica, gratuíto, médico',
        'Ônibus, taxi, açúcar',
        'Juíz, chapéu, bambu',
      ],
      indiceCorreto: 0,
    ),
    Questao(
      id: 'exemplo_106',
      topico: 'Álgebra Básica',
      materia: Materia.matematica,
      enunciado: 'Se x + 5 = 12, qual é o valor de 2x?',
      alternativas: ['7', '10', '14', '17'],
      indiceCorreto: 2,
    ),
    Questao(
      id: 'exemplo_107',
      topico: 'Concordância Verbal',
      materia: Materia.portugues,
      enunciado: 'Qual das frases abaixo apresenta correta concordância verbal?',
      alternativas: [
        'Haviam muitas pessoas na festa.',
        'Fazem dois anos que não o vejo.',
        'Deve haver soluções para o problema.',
        'Houveram problemas na reunião.',
      ],
      indiceCorreto: 2,
    ),
  ];
}
