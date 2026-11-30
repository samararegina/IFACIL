import 'package:app_ifacil/Aluno/models/questao.dart';
import 'package:app_ifacil/Aluno/widgets/alternativa_tile.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/utils/avisos.dart';
import 'package:flutter/material.dart';

/// Card de uma questão do feed: escolher a alternativa e responder.
class QuestaoCard extends StatefulWidget {
  const QuestaoCard({super.key, required this.questao});

  final Questao questao;

  @override
  State<QuestaoCard> createState() => _QuestaoCardState();
}

class _QuestaoCardState extends State<QuestaoCard> {
  int? _selecionada;
  bool _respondida = false;

  EstadoAlternativa _estado(int indice) {
    if (!_respondida) return EstadoAlternativa.normal;
    if (indice == widget.questao.indiceCorreto) {
      return EstadoAlternativa.correta;
    }
    if (indice == _selecionada) return EstadoAlternativa.errada;
    return EstadoAlternativa.normal;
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
                text: 'Questão ${questao.numero} · ',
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
                onTap: _respondida
                    ? null
                    : () => setState(() => _selecionada = i),
              ),
            if (_respondida) ...[
              const SizedBox(height: 4),
              Text(
                acertou
                    ? 'Resposta correta! +5 pontos'
                    : 'Resposta incorreta. A certa é a '
                          '${Questao.letra(questao.indiceCorreto)}.',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: acertou ? AppColors.verde : AppColors.vermelho,
                ),
              ),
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
                  onPressed: _selecionada == null || _respondida
                      ? null
                      : () => setState(() => _respondida = true),
                  child: Text(_respondida ? 'Respondida' : 'Responder'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
