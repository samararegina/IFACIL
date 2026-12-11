import 'package:app_ifacil/Aluno/models/questao.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:app_ifacil/Aluno/widgets/alternativa_tile.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/utils/avisos.dart';
import 'package:flutter/material.dart';

/// Card de uma questão do feed: escolher a alternativa e responder.
///
/// Se o aluno já respondeu antes ([alternativaAnterior]), a questão já
/// aparece corrigida e não vale pontos de novo.
class QuestaoCard extends StatefulWidget {
  const QuestaoCard({
    super.key,
    required this.questao,
    this.alternativaAnterior,
  });

  final Questao questao;
  final int? alternativaAnterior;

  @override
  State<QuestaoCard> createState() => _QuestaoCardState();
}

class _QuestaoCardState extends State<QuestaoCard> {
  static const _pontosPorAcerto = DesempenhoService.pontosPorAcerto;

  int? _selecionada;
  bool _respondida = false;
  bool _respondidaAgora = false; // respondida nesta visita (ganhou pontos)
  bool _salvando = false;

  @override
  void initState() {
    super.initState();
    final anterior = widget.alternativaAnterior;
    if (anterior != null) {
      _selecionada = anterior;
      _respondida = true;
    }
  }

  Future<void> _responder() async {
    final indice = _selecionada;
    if (indice == null || _respondida || _salvando) return;

    final questao = widget.questao;
    final acertou = indice == questao.indiceCorreto;

    setState(() => _salvando = true);

    try {
      final contou = await DesempenhoService.registrarResposta(
        questaoId: questao.id,
        materia: questao.materia.nome,
        alternativa: indice,
        acertou: acertou,
        pontosGanhos: acertou ? _pontosPorAcerto : 0,
      );

      if (!mounted) return;
      setState(() {
        _respondida = true;
        _respondidaAgora = contou;
        _salvando = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _salvando = false);
      mostrarAviso(
        context,
        'Não foi possível salvar sua resposta. Tente novamente.',
      );
    }
  }

  EstadoAlternativa _estado(int indice) {
    if (!_respondida) return EstadoAlternativa.normal;
    if (indice == widget.questao.indiceCorreto) {
      return EstadoAlternativa.correta;
    }
    if (indice == _selecionada) return EstadoAlternativa.errada;
    return EstadoAlternativa.normal;
  }

  String get _mensagemResultado {
    final questao = widget.questao;
    final acertou = _selecionada == questao.indiceCorreto;
    final letraCerta = Questao.letra(questao.indiceCorreto);

    if (!_respondidaAgora) {
      return acertou
          ? 'Você já acertou esta questão.'
          : 'Você já respondeu esta questão. A certa é a $letraCerta.';
    }
    return acertou
        ? 'Resposta correta! +$_pontosPorAcerto pontos'
        : 'Resposta incorreta. A certa é a $letraCerta.';
  }

  @override
  Widget build(BuildContext context) {
    final questao = widget.questao;
    final acertou = _selecionada == questao.indiceCorreto;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text.rich(
              TextSpan(
                text: '${questao.referencia} · ',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textoSecundario,
                ),
                children: [
                  TextSpan(
                    text: questao.materia.nome,
                    style: TextStyle(
                      color: questao.materia.cor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              questao.enunciado,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            for (final (i, texto) in questao.alternativas.indexed)
              AlternativaTile(
                letra: Questao.letra(i),
                texto: texto,
                selecionada: _selecionada == i,
                estado: _estado(i),
                onTap: _respondida || _salvando
                    ? null
                    : () => setState(() => _selecionada = i),
              ),
            if (_respondida) ...[
              const SizedBox(height: 4),
              Text(
                _mensagemResultado,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: acertou ? AppColors.verde : AppColors.vermelho,
                ),
              ),
              if (questao.explicacao.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  questao.explicacao,
                  style: const TextStyle(color: AppColors.textoSecundario),
                ),
              ],
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                TextButton.icon(
                  onPressed: () => mostrarEmBreve(context, 'Comentários'),
                  icon: const Icon(Icons.chat_bubble_outline, size: 18),
                  label: const Text('Ver comentários'),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: _selecionada == null || _respondida || _salvando
                      ? null
                      : _responder,
                  child: Text(
                    _salvando
                        ? 'Salvando...'
                        : _respondida
                        ? 'Respondida'
                        : 'Responder',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
