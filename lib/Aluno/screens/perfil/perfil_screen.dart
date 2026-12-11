import 'dart:async';

import 'package:app_ifacil/Aluno/models/materia.dart';
import 'package:app_ifacil/Aluno/screens/perfil/widgets/conquista_item.dart';
import 'package:app_ifacil/Aluno/screens/perfil/widgets/progresso_materia.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_scaffold.dart';
import 'package:app_ifacil/Aluno/widgets/avatar_usuario.dart';
import 'package:app_ifacil/Aluno/widgets/cabecalho_destaque.dart';
import 'package:app_ifacil/Aluno/widgets/estatistica_tile.dart';
import 'package:app_ifacil/Aluno/widgets/grade_responsiva.dart';
import 'package:app_ifacil/Aluno/widgets/icone_destaque.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:app_ifacil/Aluno/widgets/secao_card.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/utils/avisos.dart';
import 'package:flutter/material.dart';
import 'package:app_ifacil/Aluno/utils/dados_usuario.dart';
import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:app_ifacil/Aluno/services/perfil_service.dart';

/// Perfil do aluno: dados, estatísticas, progresso e conquistas.
class PerfilScreen extends StatefulWidget {
  const PerfilScreen({super.key});

  @override
  State<PerfilScreen> createState() => _PerfilScreenState();
}

class _PerfilScreenState extends State<PerfilScreen> {
  // Os dados ficam guardados aqui no State. Assim nenhum widget lá embaixo
  // (dentro da rolagem ou da grade) escuta o banco direto: se algum deles
  // for recriado ao rolar, ele só lê estes valores, sem se inscrever de
  // novo no mesmo stream.
  String? _polo;
  Map<String, dynamic> _resumo = const {};
  int _diasSeguidos = 0;

  final _inscricoes = <StreamSubscription<Object?>>[];

  @override
  void initState() {
    super.initState();
    _inscricoes.addAll([
      PerfilService.acompanharPolo().listen(
        (polo) => setState(() => _polo = polo),
        onError: (_) {},
      ),
      DesempenhoService.acompanharResumo().listen(
        (resumo) => setState(() => _resumo = resumo),
        onError: (_) {},
      ),
      DesempenhoService.acompanharDiasSeguidos().listen(
        (dias) => setState(() => _diasSeguidos = dias),
        onError: (_) {},
      ),
    ]);
  }

  @override
  void dispose() {
    for (final inscricao in _inscricoes) {
      inscricao.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final questoes = (_resumo['questoesRespondidas'] as num?)?.toInt() ?? 0;
    final acertos = (_resumo['acertos'] as num?)?.toInt() ?? 0;
    final pontos = (_resumo['pontos'] as num?)?.toInt() ?? 0;
    final taxa = questoes == 0 ? 0 : (acertos * 100 / questoes).round();

    return AlunoScaffold(
      titulo: 'Meu perfil',
      body: ResponsiveBody(
        cabecalho: CabecalhoDestaque(
          children: [
            const AvatarUsuario(raio: 44),
            const SizedBox(height: 12),
            Text(
              DadosUsuario.nome,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            Text(_polo ?? 'Estudante IFMA'),
          ],
        ),
        children: [
          Card(
            child: Column(
              children: [
                _InfoTile(
                  icone: Icons.email_outlined,
                  rotulo: 'E-mail',
                  valor: DadosUsuario.email,
                ),
                const Divider(indent: 16, endIndent: 16),
                _InfoTile(
                  icone: Icons.calendar_today_outlined,
                  rotulo: 'Membro desde',
                  valor: DadosUsuario.membroDesde,
                ),
              ],
            ),
          ),
          SecaoCard(
            titulo: 'Estatísticas principais',
            child: GradeResponsiva(
              larguraMaxItem: 200,
              children: [
                EstatisticaTile(
                  icone: Icons.track_changes,
                  cor: AppColors.verde,
                  valor: '$questoes',
                  rotulo: 'Questões respondidas',
                ),
                EstatisticaTile(
                  icone: Icons.workspace_premium_outlined,
                  cor: AppColors.laranja,
                  valor: '$pontos',
                  rotulo: 'Pontos totais',
                ),
                EstatisticaTile(
                  icone: Icons.trending_up,
                  cor: AppColors.azul,
                  valor: '$taxa%',
                  rotulo: 'Taxa de acerto',
                ),
                EstatisticaTile(
                  icone: Icons.local_fire_department,
                  cor: AppColors.vermelho,
                  valor: '$_diasSeguidos',
                  rotulo: 'Dias de sequência',
                ),
              ],
            ),
          ),
          const SecaoCard(
            titulo: 'Progresso por matéria',
            child: Column(
              children: [
                ProgressoMateria(
                  materia: Materia.matematica,
                  progresso: 0.65,
                  respondidas: 142,
                ),
                ProgressoMateria(
                  materia: Materia.portugues,
                  progresso: 0.52,
                  respondidas: 92,
                ),
              ],
            ),
          ),
          const SecaoCard(
            titulo: 'Conquistas recentes',
            child: GradeResponsiva(
              larguraMaxItem: 120,
              alturaItem: 112,
              children: [
                ConquistaItem(
                  icone: Icons.emoji_events,
                  cor: AppColors.laranja,
                  titulo: '100 Questões',
                ),
                ConquistaItem(
                  icone: Icons.star,
                  cor: AppColors.azul,
                  titulo: 'Primeira Semana',
                ),
                ConquistaItem(
                  icone: Icons.track_changes,
                  cor: AppColors.vermelho,
                  titulo: 'Simulado Real',
                  desbloqueada: false,
                ),
              ],
            ),
          ),
          FilledButton.icon(
            onPressed: () => mostrarEmBreve(context, 'Editar perfil'),
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Editar perfil'),
          ),
        ],
      ),
    );
  }
}

/// Linha de informação do perfil (ícone, rótulo pequeno e valor).
class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icone,
    required this.rotulo,
    required this.valor,
  });

  final IconData icone;
  final String rotulo;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: IconeDestaque(
        icone: icone,
        cor: AppColors.texto,
        fundo: Colors.white,
        tamanho: 40,
      ),
      title: Text(
        rotulo,
        style: const TextStyle(fontSize: 12, color: AppColors.textoSecundario),
      ),
      subtitle: Text(
        valor,
        style: const TextStyle(fontSize: 16, color: AppColors.texto),
      ),
    );
  }
}
