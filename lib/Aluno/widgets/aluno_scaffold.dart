import 'package:flutter/material.dart';

/// Estrutura padrão das telas do aluno: barra verde no topo + conteúdo.
///
/// Use [titulo] para um texto simples ou [tituloWidget] para algo
/// personalizado (ex.: logo + saudação no Início).
///
/// Nas abas (Início, Questões...) a barra de navegação de baixo vem do
/// AlunoShell. Em telas abertas por cima (Ranking, Perfil) o botão de
/// voltar aparece sozinho.
class AlunoScaffold extends StatelessWidget {
  const AlunoScaffold({
    super.key,
    this.titulo,
    this.tituloWidget,
    required this.body,
    this.actions,
    this.onVoltar,
    this.alturaBarra,
  }) : assert(titulo != null || tituloWidget != null);

  final String? titulo;
  final Widget? tituloWidget;
  final Widget body;
  final List<Widget>? actions;

  /// Ação da setinha de voltar. Use nas abas (que não têm tela anterior)
  /// para voltar ao Início. Em telas abertas por cima, deixe null: a
  /// setinha aparece sozinha e volta para a tela anterior.
  final VoidCallback? onVoltar;

  /// Altura da barra verde (null = padrão). Use quando o título tem
  /// duas linhas, como no Início.
  final double? alturaBarra;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: alturaBarra,
        leading: onVoltar == null ? null : BackButton(onPressed: onVoltar),
        title: tituloWidget ?? Text(titulo!),
        actions: actions,
      ),
      body: SafeArea(top: false, bottom: false, child: body),
    );
  }
}
