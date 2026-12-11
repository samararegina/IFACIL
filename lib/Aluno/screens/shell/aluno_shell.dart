import 'package:app_ifacil/Aluno/screens/home/home_screen.dart';
import 'package:app_ifacil/Aluno/screens/materiais/materiais_screen.dart';
import 'package:app_ifacil/Aluno/screens/polo/escolher_polo_screen.dart';
import 'package:app_ifacil/Aluno/screens/questoes/questoes_screen.dart';
import 'package:app_ifacil/Aluno/screens/simulados/simulados_screen.dart';
import 'package:app_ifacil/Aluno/services/perfil_service.dart';
import 'package:app_ifacil/Aluno/services/ranking_service.dart';
import 'package:app_ifacil/Aluno/widgets/aluno_menu_lateral.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Abas da barra de navegação de baixo (na mesma ordem dos botões).
enum AbaAluno { inicio, questoes, simulados, materiais }

/// Tela "moldura" do aluno: mostra a aba escolhida e a barra de
/// navegação embaixo. O 5º botão (Menu) abre o menu lateral.
class AlunoShell extends StatefulWidget {
  const AlunoShell({super.key});

  /// Troca de aba a partir de qualquer tela dentro do shell.
  /// Ex.: `AlunoShell.irPara(context, AbaAluno.questoes);`
  static void irPara(BuildContext context, AbaAluno aba) {
    context.findAncestorStateOfType<_AlunoShellState>()?._trocarAba(aba);
  }

  @override
  State<AlunoShell> createState() => _AlunoShellState();
}

class _AlunoShellState extends State<AlunoShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  AbaAluno _aba = AbaAluno.inicio;

  // Quem ainda não tem polo (ex.: 1º acesso pelo Google) escolhe antes.
  late final Stream<String?> _polo = PerfilService.acompanharPolo();

  // As telas de cada aba. O IndexedStack mantém o estado delas
  // (filtro escolhido, rolagem...) ao trocar de aba.
  static const _telas = [
    HomeScreen(),
    QuestoesScreen(),
    SimuladosScreen(),
    MateriaisScreen(),
  ];

  @override
  void initState() {
    super.initState();
    // Garante que o aluno apareça no ranking (ignora se falhar).
    RankingService.garantirMinhaLinha().catchError((_) {});
  }

  void _trocarAba(AbaAluno aba) => setState(() => _aba = aba);

  void _aoTocar(int indice) {
    if (indice == AbaAluno.values.length) {
      // Último botão: abre o menu, sem trocar a aba atual.
      _scaffoldKey.currentState?.openEndDrawer();
    } else {
      _trocarAba(AbaAluno.values[indice]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String?>(
      stream: _polo,
      builder: (context, snapshot) {
        final semPolo =
            snapshot.connectionState == ConnectionState.active &&
            !snapshot.hasError &&
            snapshot.data == null;
        return semPolo ? const EscolherPoloScreen() : _moldura();
      },
    );
  }

  /// Abas + barra de navegação + menu lateral.
  Widget _moldura() {
    return PopScope(
      // Fora do Início, o "voltar" do celular volta para o Início.
      canPop: _aba == AbaAluno.inicio,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _trocarAba(AbaAluno.inicio);
      },
      child: Scaffold(
        key: _scaffoldKey,
        endDrawer: const AlunoMenuLateral(),
        body: IndexedStack(index: _aba.index, children: _telas),
        // Linha fina em cima da barra no lugar da sombra.
        bottomNavigationBar: DecoratedBox(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.borda)),
          ),
          child: NavigationBar(
            selectedIndex: _aba.index,
            onDestinationSelected: _aoTocar,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Início',
              ),
              NavigationDestination(
                icon: Icon(Icons.help_outline),
                selectedIcon: Icon(Icons.help),
                label: 'Questões',
              ),
              NavigationDestination(
                icon: Icon(Icons.description_outlined),
                selectedIcon: Icon(Icons.description),
                label: 'Simulados',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book),
                label: 'Materiais',
              ),
              NavigationDestination(icon: Icon(Icons.menu), label: 'Menu'),
            ],
          ),
        ),
      ),
    );
  }
}
