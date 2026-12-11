import 'dart:async';

import 'package:app_ifacil/Aluno/models/questao.dart';
import 'package:app_ifacil/Aluno/models/tipo_simulado.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:app_ifacil/Aluno/services/questoes_service.dart';
import 'package:app_ifacil/Aluno/widgets/alternativa_tile.dart';
import 'package:app_ifacil/Aluno/widgets/barra_progresso.dart';
import 'package:app_ifacil/Aluno/widgets/estados.dart';
import 'package:app_ifacil/Aluno/widgets/materia_tag.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Tela do simulado: uma questão por vez, com cronômetro
/// (no Simulado Real) e botões Anterior / Próxima.
///
/// As questões são sorteadas entre as aprovadas no banco.
/// O resultado do simulado não soma pontos no ranking.
class SimuladoEmAndamentoScreen extends StatefulWidget {
  const SimuladoEmAndamentoScreen({super.key, required this.config});

  /// Tipo do simulado e quantas questões de cada matéria.
  final ConfigSimulado config;

  TipoSimulado get tipo => config.tipo;

  @override
  State<SimuladoEmAndamentoScreen> createState() =>
      _SimuladoEmAndamentoScreenState();
}

class _SimuladoEmAndamentoScreenState extends State<SimuladoEmAndamentoScreen> {
  int _indice = 0;
  final Map<int, int> _respostas = {}; // questão → alternativa escolhida
  Timer? _timer;
  Duration? _restante;

  List<Questao>? _questoes; // null enquanto carrega
  bool _erroAoCarregar = false;

  int get _total => _questoes?.length ?? 0;

  Questao _questao(int indice) => _questoes![indice];

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  /// Sorteia as questões e só então liga o cronômetro.
  Future<void> _carregar() async {
    try {
      final questoes = await QuestoesService.sortearParaSimulado(widget.config);
      if (!mounted) return;

      setState(() {
        _questoes = questoes;
        _restante = widget.tipo.tempoLimite;
      });

      if (_restante != null && questoes.isNotEmpty) {
        _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tique());
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _erroAoCarregar = true);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _tique() {
    if (_restante! <= Duration.zero) {
      _timer?.cancel();
      _finalizar();
      return;
    }
    setState(() => _restante = _restante! - const Duration(seconds: 1));
  }

  String _formatar(Duration d) {
    String dois(int n) => n.toString().padLeft(2, '0');
    return '${dois(d.inHours)}:${dois(d.inMinutes % 60)}:'
        '${dois(d.inSeconds % 60)}';
  }

  Future<void> _confirmarDesistir() async {
    final desistir = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Desistir do simulado?'),
        content: const Text('Suas respostas serão perdidas.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Continuar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.vermelho),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Desistir'),
          ),
        ],
      ),
    );
    if (desistir == true && mounted) Navigator.pop(context);
  }

  bool _finalizando = false; // evita salvar duas vezes

  Future<void> _finalizar() async {
    if (_finalizando) return;
    _finalizando = true;
    _timer?.cancel();
    var acertos = 0;
    _respostas.forEach((indice, resposta) {
      if (_questao(indice).indiceCorreto == resposta) acertos++;
    });

    // Salva o resultado (aparece no Início) e soma os pontos, se valer.
    String mensagemPontos;
    try {
      final resultado = await DesempenhoService.registrarSimulado(
        tipo: widget.tipo,
        acertos: acertos,
        total: _total,
      );
      if (widget.tipo != TipoSimulado.real) {
        mensagemPontos = 'O Simulado Personalizado é só treino: não vale pontos.';
      } else if (resultado.valeu) {
        mensagemPontos = 'Você ganhou +${resultado.pontos} pontos!';
      } else {
        mensagemPontos =
            'Você já fez um Simulado Real hoje, então este não vale pontos.';
      }
    } catch (_) {
      mensagemPontos = 'Não foi possível salvar o resultado.';
    }

    if (!mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.emoji_events, color: AppColors.laranja, size: 48),
        title: const Text('Simulado finalizado!'),
        content: Text(
          'Você acertou $acertos de $_total questões.\n$mensagemPontos',
          textAlign: TextAlign.center,
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Ok'),
          ),
        ],
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final questoes = _questoes;

    // Carregando, erro ou sem questões no banco.
    if (questoes == null || questoes.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.tipo.nome)),
        body: ResponsiveBody(
          children: [
            if (_erroAoCarregar)
              const EstadoVazio.erro()
            else if (questoes == null)
              const Carregando()
            else
              const EstadoVazio(
                icone: Icons.quiz_outlined,
                mensagem:
                    'Ainda não há questões aprovadas para montar o '
                    'simulado. Volte quando os professores cadastrarem mais.',
              ),
          ],
        ),
      );
    }

    final questao = _questao(_indice);
    final ultima = _indice == _total - 1;
    final progresso = (_indice + 1) / _total;

    return PopScope(
      canPop: false, // o botão voltar pergunta antes de sair
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmarDesistir();
      },
      child: Scaffold(
        appBar: AppBar(
          // A setinha pergunta antes de sair do simulado.
          leading: BackButton(onPressed: _confirmarDesistir),
          title: Text(widget.tipo.nome),
          actions: [
            if (_restante != null)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Chip(
                  avatar: const Icon(
                    Icons.timer_outlined,
                    size: 18,
                    color: AppColors.verde,
                  ),
                  label: Text(_formatar(_restante!)),
                  labelStyle: const TextStyle(
                    color: AppColors.verde,
                    fontWeight: FontWeight.w600,
                  ),
                  backgroundColor: Colors.white,
                  side: BorderSide.none,
                  shape: AppRaio.forma,
                ),
              ),
          ],
        ),
        body: SafeArea(
          top: false,
          child: ResponsiveBody(
            espaco: 12,
            children: [
              Row(
                children: [
                  Text('Questão ${_indice + 1} de $_total'),
                  const Spacer(),
                  Text(
                    '${(progresso * 100).round()}%',
                    style: const TextStyle(
                      color: AppColors.verde,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              BarraProgresso(valor: progresso),
              Align(
                alignment: Alignment.centerLeft,
                child: MateriaTag(materia: questao.materia),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    questao.enunciado,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
              Column(
                children: [
                  for (final (i, texto) in questao.alternativas.indexed)
                    AlternativaTile(
                      letra: Questao.letra(i),
                      texto: texto,
                      selecionada: _respostas[_indice] == i,
                      onTap: () => setState(() => _respostas[_indice] = i),
                    ),
                ],
              ),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _indice == 0
                        ? null
                        : () => setState(() => _indice--),
                    icon: const Icon(Icons.chevron_left),
                    label: const Text('Anterior'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: ultima
                        ? _finalizar
                        : () => setState(() => _indice++),
                    child: Text(ultima ? 'Finalizar' : 'Próxima'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
