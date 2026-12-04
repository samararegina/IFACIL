import 'package:firebase_auth/firebase_auth.dart';

abstract final class DadosUsuario {
  static String get nome {
    final usuario = FirebaseAuth.instance.currentUser;
    final nomeFirebase = usuario?.displayName?.trim();

    if (nomeFirebase != null && nomeFirebase.isNotEmpty) {
      return nomeFirebase;
    }

    final email = usuario?.email;
    if (email != null && email.contains('@')) {
      return email.split('@').first;
    }

    return 'Aluno';
  }

  static String get primeiroNome =>
      nome.trim().split(RegExp(r'\s+')).first;

  static String get iniciais {
    final partes = nome
        .trim()
        .split(RegExp(r'\s+'))
        .where((parte) => parte.isNotEmpty);

    return partes.take(2).map((parte) => parte[0].toUpperCase()).join();
  }

  static String get email =>
      FirebaseAuth.instance.currentUser?.email ?? '';
}