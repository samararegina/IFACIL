import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/data/dados_mock.dart';
import 'package:app_ifacil/Aluno/widgets/avatar_iniciais.dart';
import 'package:app_ifacil/core/constants/app_assets.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:app_ifacil/core/utils/avisos.dart';
import 'package:flutter/material.dart';
import 'package:app_ifacil/Aluno/utils/dados_usuario.dart';

/// Menu lateral aberto pelo botão "Menu" da barra de navegação.
///
/// - Topo: cabeçalho verde com os dados do aluno.
/// - Meio (rolável): Ranking, Meu perfil, Ajuda...
/// - Fundo (fixo): logo do IFMA e "Sair do aplicativo".
class AlunoMenuLateral extends StatelessWidget {
  const AlunoMenuLateral({super.key});

  /// Fecha o menu e abre a tela por cima (com botão de voltar).
  void _abrir(BuildContext context, String rota) {
    Navigator.pop(context);
    Navigator.pushNamed(context, rota);
  }

  @override
  Widget build(BuildContext context) {
    const aluno = DadosMock.aluno;

    return Drawer(
      backgroundColor: Colors.white,
      clipBehavior: Clip.antiAlias, // cabeçalho verde respeita os cantos
      child: Column(
        children: [
          // ------------------------------------------------- Cabeçalho
          Container(
            width: double.infinity,
            color: AppColors.verde,
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.paddingOf(context).top + 20,
              20,
              20,
            ),
            child: Row(
              children: [
                AvatarIniciais(
                  iniciais: DadosUsuario.iniciais,
                  raio: 28,
                  cor: Colors.white,
                  corTexto: AppColors.verde,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DadosUsuario.nome,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        aluno.turma,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ------------------------------------------------- Opções
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                _Item(
                  icone: Icons.emoji_events_outlined,
                  titulo: 'Ranking',
                  onTap: () => _abrir(context, AlunoRoutes.ranking),
                ),
                _Item(
                  icone: Icons.person_outline,
                  titulo: 'Meu perfil',
                  onTap: () => _abrir(context, AlunoRoutes.perfil),
                ),
                _Item(
                  icone: Icons.help_center_outlined,
                  titulo: 'Ajuda',
                  onTap: () => mostrarEmBreve(context, 'Ajuda'),
                ),
              ],
            ),
          ),

          // ------------------------------------------------- Rodapé fixo
          Padding(
            padding: const EdgeInsets.all(16),
            child: Image.asset(AppAssets.logoIfma, height: 44),
          ),
          const Divider(),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: _Item(
                icone: Icons.logout,
                titulo: 'Sair do aplicativo',
                cor: AppColors.vermelho,
                onTap: () => AlunoRoutes.sair(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Um item do menu lateral.
class _Item extends StatelessWidget {
  const _Item({
    required this.icone,
    required this.titulo,
    required this.onTap,
    this.cor = AppColors.texto,
  });

  final IconData icone;
  final String titulo;
  final VoidCallback onTap;
  final Color cor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icone, color: cor),
      title: Text(titulo, style: TextStyle(color: cor)),
      shape: AppRaio.forma,
      onTap: onTap,
    );
  }
}
