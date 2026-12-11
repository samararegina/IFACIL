import 'package:app_ifacil/Aluno/models/tipo_simulado.dart';
import 'package:app_ifacil/Aluno/models/topico.dart';
import 'package:app_ifacil/Aluno/screens/auth/cadastro_screen.dart';
import 'package:app_ifacil/Aluno/screens/auth/entrar_screen.dart';
import 'package:app_ifacil/Aluno/screens/perfil/perfil_screen.dart';
import 'package:app_ifacil/Aluno/screens/questoes/feed_questoes_screen.dart';
import 'package:app_ifacil/Aluno/screens/ranking/ranking_screen.dart';
import 'package:app_ifacil/Aluno/screens/shell/aluno_shell.dart';
import 'package:app_ifacil/Aluno/screens/simulados/simulado_em_andamento_screen.dart';
import 'package:app_ifacil/Aluno/services/auth_service.dart';
import 'package:flutter/material.dart';

/// Todas as rotas (telas) do aluno ficam aqui.
///
/// Para abrir uma tela: `Navigator.pushNamed(context, AlunoRoutes.ranking)`.
abstract final class AlunoRoutes {
  static const entrar = 'aluno/entrar';
  static const cadastro = 'aluno/cadastro';

  /// Tela principal com a barra de navegação (Início, Questões,
  /// Simulados, Materiais e Menu).
  static const home = 'aluno/home';

  // Telas abertas por cima das abas (têm botão de voltar).
  static const feedQuestoes = 'aluno/questoes/feed';
  static const simuladoEmAndamento = 'aluno/simulados/em-andamento';
  static const ranking = 'aluno/ranking';
  static const perfil = 'aluno/perfil';

  static Map<String, WidgetBuilder> get rotas => {
    entrar: (_) => const EntrarScreen(),
    cadastro: (_) => const CadastroScreen(),
    home: (_) => const AlunoShell(),
    // Recebe o tópico escolhido na lista de questões.
    feedQuestoes: (context) => FeedQuestoesScreen(
      topico: ModalRoute.of(context)!.settings.arguments as Topico,
    ),
    // Recebe como montar o simulado (Real ou Personalizado).
    simuladoEmAndamento: (context) => SimuladoEmAndamentoScreen(
      config:
          ModalRoute.of(context)!.settings.arguments as ConfigSimulado? ??
          ConfigSimulado.real,
    ),
    ranking: (_) => const RankingScreen(),
    perfil: (_) => const PerfilScreen(),
  };

  /// Sai da conta e volta para a tela de login.
static Future<void> sair(BuildContext context) async {
  await AuthService.sair();

  if (!context.mounted) return;

  Navigator.pushNamedAndRemoveUntil(
    context,
    entrar,
    (_) => false,
  );
}
}
