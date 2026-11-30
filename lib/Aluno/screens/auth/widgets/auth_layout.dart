import 'package:app_ifacil/core/constants/app_assets.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Estrutura comum das telas de login e cadastro:
/// logo do IFácil, título, subtítulo, formulário e logo do IFMA no fim.
///
/// O conteúdo fica centralizado e com largura máxima de 420
/// (fica bonito em celular, tablet e web).
class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.children,
  });

  final String titulo;
  final String subtitulo;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

    // Se veio de outra tela (ex.: cadastro aberto pelo login),
    // mostra "← Voltar" no topo, igual ao app do IFMA.
    final podeVoltar = ModalRoute.of(context)?.canPop ?? false;

    return Scaffold(
      appBar: podeVoltar
          ? AppBar(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.texto,
              titleSpacing: 0,
              title: const Text(
                'Voltar',
                style: TextStyle(
                  color: AppColors.texto,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )
          : null,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(AppAssets.logoIfacil, height: 110),
                  const SizedBox(height: 8),
                  Text(
                    titulo,
                    textAlign: TextAlign.center,
                    style: textos.headlineSmall?.copyWith(
                      color: AppColors.verde,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitulo,
                    textAlign: TextAlign.center,
                    style: textos.bodyLarge?.copyWith(
                      color: AppColors.textoSecundario,
                    ),
                  ),
                  const SizedBox(height: 28),
                  ...children,
                  const SizedBox(height: 32),
                  Image.asset(AppAssets.logoIfma, height: 44),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Linha "——— ou ———" entre o login normal e o do Google.
class DivisorOu extends StatelessWidget {
  const DivisorOu({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(child: Divider()),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              'ou',
              style: TextStyle(color: AppColors.textoSecundario),
            ),
          ),
          Expanded(child: Divider()),
        ],
      ),
    );
  }
}
