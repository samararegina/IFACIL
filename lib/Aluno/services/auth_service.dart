import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Login com Google e saída da conta.
class AuthService {
  static bool _googleIniciado = false;

  /// ID do cliente "Web" do projeto Firebase (vem do google-services.json,
  /// `client_type: 3`). O Android precisa dele para devolver o idToken.
  /// Não é segredo: pode ficar no código.
  static const _idClienteWeb =
      '48966231102-kpgs2dneto8gn2r8022dlchppbk3ljdc.apps.googleusercontent.com';

  /// Abre a escolha de conta do Google e entra no Firebase.
  ///
  /// Retorna false se o aluno fechou a janela sem escolher uma conta.
  /// Se for o primeiro acesso, cria o cadastro do aluno no banco.
  static Future<bool> entrarComGoogle() async {
    final UserCredential credencial;

    if (kIsWeb) {
      // No navegador o próprio Firebase abre a janela do Google.
      credencial = await FirebaseAuth.instance.signInWithPopup(
        GoogleAuthProvider(),
      );
    } else {
      if (!_googleIniciado) {
        await GoogleSignIn.instance.initialize(
          serverClientId: defaultTargetPlatform == TargetPlatform.android
              ? _idClienteWeb
              : null,
        );
        _googleIniciado = true;
      }

      if (!GoogleSignIn.instance.supportsAuthenticate()) {
        throw UnsupportedError('Login com Google não disponível aqui.');
      }

      final GoogleSignInAccount conta;
      try {
        conta = await GoogleSignIn.instance.authenticate();
      } on GoogleSignInException catch (e) {
        if (e.code == GoogleSignInExceptionCode.canceled) return false;
        rethrow;
      }

      credencial = await FirebaseAuth.instance.signInWithCredential(
        GoogleAuthProvider.credential(idToken: conta.authentication.idToken),
      );
    }

    final usuario = credencial.user;
    if (usuario != null) await _criarCadastroSeNovo(usuario);
    return true;
  }

  /// No primeiro login com Google, cria `usuarios/{uid}` como aluno.
  static Future<void> _criarCadastroSeNovo(User usuario) async {
    final ref = FirebaseDatabase.instance.ref('usuarios/${usuario.uid}');
    if ((await ref.get()).exists) return;

    final nomeGoogle = usuario.displayName?.trim() ?? '';
    final nome = nomeGoogle.isNotEmpty ? nomeGoogle : (usuario.email ?? 'Aluno');

    await ref.set({'nome': nome, 'email': usuario.email, 'tipo': 'aluno'});
    await entrarNoRanking(usuario.uid, nome);
  }

  /// Coloca o aluno no ranking com 0 pontos.
  ///
  /// Se falhar (ex.: regras do banco sem o nó `ranking`), não impede o
  /// cadastro: o aluno entra no ranking na primeira questão respondida.
  static Future<void> entrarNoRanking(String uid, String nome) async {
    try {
      await FirebaseDatabase.instance.ref('ranking/$uid').set({
        'nome': nome,
        'pontos': 0,
      });
    } catch (_) {}
  }

  /// Sai do Firebase e do Google (assim a escolha de conta aparece de
  /// novo no próximo login).
  static Future<void> sair() async {
    if (!kIsWeb && _googleIniciado) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (_) {}
    }
    await FirebaseAuth.instance.signOut();
  }
}
