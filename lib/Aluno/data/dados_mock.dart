import 'package:app_ifacil/Aluno/models/aluno.dart';
import 'package:app_ifacil/Aluno/models/aluno_ranking.dart';
import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/Aluno/models/material_estudo.dart';
import 'package:app_ifacil/Aluno/models/questao.dart';
import 'package:app_ifacil/Aluno/models/topico.dart';

/// Dados de exemplo para montar as telas.
///
/// Quando o back-end estiver pronto, troque estes dados pelos reais.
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

  static const topicos = [
    Topico(
      titulo: 'Frações e Decimais',
      materia: Materia.matematica,
      respondidas: 18,
      total: 24,
    ),
    Topico(
      titulo: 'Geometria Plana',
      materia: Materia.matematica,
      respondidas: 12,
      total: 30,
    ),
    Topico(
      titulo: 'Interpretação de Texto',
      materia: Materia.portugues,
      respondidas: 20,
      total: 20,
    ),
    Topico(
      titulo: 'Gramática: Sintaxe',
      materia: Materia.portugues,
      respondidas: 7,
      total: 28,
    ),
    Topico(
      titulo: 'Álgebra Básica',
      materia: Materia.matematica,
      respondidas: 0,
      total: 32,
    ),
  ];

  static const questoes = [
    Questao(
      numero: 101,
      materia: Materia.matematica,
      enunciado: 'Qual é o resultado da expressão: (8 + 2) × 5 - 12 ÷ 3?',
      alternativas: ['46', '48', '50', '52'],
      indiceCorreto: 0,
    ),
    Questao(
      numero: 102,
      materia: Materia.matematica,
      enunciado: 'Qual é o resultado da soma de 3/4 + 1/2?',
      alternativas: ['5/4 (ou 1 1/4)', '4/6 (ou 2/3)', '5/6', '7/8'],
      indiceCorreto: 0,
    ),
    Questao(
      numero: 103,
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
      numero: 104,
      materia: Materia.matematica,
      enunciado:
          'Um triângulo tem ângulos internos medindo 45°, 60° e x°. '
          'Qual é o valor de x?',
      alternativas: ['75°', '85°', '90°', '65°'],
      indiceCorreto: 0,
    ),
    Questao(
      numero: 105,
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
      numero: 106,
      materia: Materia.matematica,
      enunciado: 'Se x + 5 = 12, qual é o valor de 2x?',
      alternativas: ['7', '10', '14', '17'],
      indiceCorreto: 2,
    ),
    Questao(
      numero: 107,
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

  // --------------------------------------------------------------- Materiais

  static const materiais = [
    MaterialEstudo(
      titulo: 'Frações - Conceitos Básicos',
      materia: Materia.matematica,
      tipo: TipoMaterial.pdf,
      detalhe: '12 páginas · 2.4 MB',
    ),
    MaterialEstudo(
      titulo: 'Videoaula: Geometria Plana',
      materia: Materia.matematica,
      tipo: TipoMaterial.video,
      detalhe: '15:30',
    ),
    MaterialEstudo(
      titulo: 'Interpretação de Texto - Guia Completo',
      materia: Materia.portugues,
      tipo: TipoMaterial.pdf,
      detalhe: '18 páginas · 3.1 MB',
    ),
    MaterialEstudo(
      titulo: 'Videoaula: Sintaxe e Morfologia',
      materia: Materia.portugues,
      tipo: TipoMaterial.video,
      detalhe: '22:45',
    ),
    MaterialEstudo(
      titulo: 'Álgebra - Exercícios Resolvidos',
      materia: Materia.matematica,
      tipo: TipoMaterial.pdf,
      detalhe: '8 páginas · 1.8 MB',
    ),
    MaterialEstudo(
      titulo: 'Literatura Brasileira - Resumo',
      materia: Materia.portugues,
      tipo: TipoMaterial.pdf,
      detalhe: '24 páginas · 4.2 MB',
    ),
  ];

  // ----------------------------------------------------------------- Ranking

  static const ranking = [
    AlunoRanking(posicao: 1, nome: 'Ana Silva', iniciais: 'AS', pontos: 2450, pontosSemana: 120),
    AlunoRanking(posicao: 2, nome: 'Pedro Costa', iniciais: 'PC', pontos: 2380, pontosSemana: 85),
    AlunoRanking(posicao: 3, nome: 'Maria Santos', iniciais: 'MS', pontos: 2250, pontosSemana: 95),
    AlunoRanking(posicao: 4, nome: 'João Silva', iniciais: 'JS', pontos: 2100, pontosSemana: 60, ehVoce: true),
    AlunoRanking(posicao: 5, nome: 'Lucas Oliveira', iniciais: 'LO', pontos: 2050, pontosSemana: 45),
    AlunoRanking(posicao: 6, nome: 'Juliana Lima', iniciais: 'JL', pontos: 1980, pontosSemana: 70),
    AlunoRanking(posicao: 7, nome: 'Rafael Souza', iniciais: 'RS', pontos: 1920, pontosSemana: 55),
    AlunoRanking(posicao: 8, nome: 'Camila Pereira', iniciais: 'CP', pontos: 1850, pontosSemana: 40),
    AlunoRanking(posicao: 9, nome: 'Bruno Alves', iniciais: 'BA', pontos: 1790, pontosSemana: 35),
    AlunoRanking(posicao: 10, nome: 'Fernanda Costa', iniciais: 'FC', pontos: 1720, pontosSemana: 50),
  ];

  // --------------------------------------------------------------- Início

  /// Média de acertos (%) de cada dia da semana.
  static const desempenhoSemanal = [
    ('Seg', 80),
    ('Ter', 95),
    ('Qua', 60),
    ('Qui', 92),
    ('Sex', 70),
    ('Sáb', 50),
    ('Dom', 30),
  ];

  static const missaoFeitas = 7;
  static const missaoTotal = 10;
  static const metaSemanalFeitas = 72;
  static const metaSemanalTotal = 100;
}
