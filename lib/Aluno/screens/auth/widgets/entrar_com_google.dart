import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/services/auth_service.dart';
import 'package:app_ifacil/core/utils/avisos.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// Ação do botão "Continuar com Google", usada no login e no cadastro.
///
/// Mostra uma mensagem se der erro e vai para o Início se der certo.
Future<void> entrarComGoogle(BuildContext context) async {
  try {
    final entrou = await AuthService.entrarComGoogle();
    if (!entrou || !context.mounted) return;

    Navigator.pushNamedAndRemoveUntil(context, AlunoRoutes.home, (_) => false);
  } on FirebaseAuthException catch (e) {
    if (!context.mounted) return;
    final mensagem = switch (e.code) {
      'network-request-failed' => 'Verifique sua conexão com a internet.',
      'user-disabled' => 'Esta conta foi desativada.',
      _ => 'Não foi possível entrar com o Google. Tente novamente.',
    };
    mostrarAviso(context, mensagem);
  } catch (_) {
    if (!context.mounted) return;
    mostrarAviso(context, 'Não foi possível entrar com o Google. Tente novamente.');
  }
}
