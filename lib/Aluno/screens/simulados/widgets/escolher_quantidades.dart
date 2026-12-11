import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/Aluno/models/tipo_simulado.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Abre uma janela de baixo para o aluno escolher quantas questões de
/// cada matéria quer no Simulado Personalizado.
///
/// Retorna null se ele fechar sem começar.
Future<ConfigSimulado?> escolherQuantidades(BuildContext context) {
  return showModalBottomSheet<ConfigSimulado>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const _EscolherQuantidades(),
  );
}

class _EscolherQuantidades extends StatefulWidget {
  const _EscolherQuantidades();

  @override
  State<_EscolherQuantidades> createState() => _EscolherQuantidadesState();
}

class _EscolherQuantidadesState extends State<_EscolherQuantidades> {
  final _quantidades = {for (final materia in Materia.values) materia: 5};

  int get _total => _quantidades.values.fold(0, (soma, n) => soma + n);

  void _comecar() {
    Navigator.pop(
      context,
      ConfigSimulado(
        tipo: TipoSimulado.personalizado,
        matematica: _quantidades[Materia.matematica] ?? 0,
        portugues: _quantidades[Materia.portugues] ?? 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Monte seu simulado',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            const Text(
              'Escolha quantas questões de cada matéria '
              '(até ${ConfigSimulado.maximoPorMateria}).',
              style: TextStyle(color: AppColors.textoSecundario),
            ),
            const SizedBox(height: 16),
            for (final materia in Materia.values) ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      materia.nome,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Text(
                    '${_quantidades[materia]} questões',
                    style: TextStyle(
                      color: materia.cor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Slider(
                value: (_quantidades[materia] ?? 0).toDouble(),
                max: ConfigSimulado.maximoPorMateria.toDouble(),
                divisions: ConfigSimulado.maximoPorMateria,
                label: '${_quantidades[materia]}',
                activeColor: materia.cor,
                onChanged: (valor) =>
                    setState(() => _quantidades[materia] = valor.round()),
              ),
            ],
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _total == 0 ? null : _comecar,
              child: Text(
                _total == 0
                    ? 'Escolha pelo menos 1 questão'
                    : 'Começar ($_total questões)',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
