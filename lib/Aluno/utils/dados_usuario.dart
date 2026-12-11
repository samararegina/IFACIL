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

  static String get iniciais => iniciaisDe(nome);

  /// Iniciais de qualquer nome (ex.: "Ana Silva" → "AS").
  /// Usado também no ranking, para os outros alunos.
  static String iniciaisDe(String nomeCompleto) {
    final partes = nomeCompleto
        .trim()
        .split(RegExp(r'\s+'))
        .where((parte) => parte.isNotEmpty);

    return partes.take(2).map((parte) => parte[0].toUpperCase()).join();
  }

  static String get email =>
      FirebaseAuth.instance.currentUser?.email ?? '';

  /// Mês e ano em que a conta foi criada (ex.: "Dezembro de 2026").
  static String get membroDesde {
    final criadaEm = FirebaseAuth.instance.currentUser?.metadata.creationTime;
    if (criadaEm == null) return '–';

    const meses = [
      'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
      'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro',
    ];
    final local = criadaEm.toLocal();
    return '${meses[local.month - 1]} de ${local.year}';
  }
}
