import 'package:app_ifacil/Aluno/services/auth_service.dart';
import 'package:app_ifacil/Aluno/utils/dados_usuario.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

/// Lê e salva dados do cadastro do aluno logado.
class PerfilService {
  /// Polo do aluno. Emite null quando ele ainda não escolheu um polo.
  static Stream<String?> acompanharPolo() {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) return Stream.value(null);

    return FirebaseDatabase.instance
        .ref('usuarios/${usuario.uid}/polo')
        .onValue
        .map((evento) {
          final polo = evento.snapshot.value?.toString().trim() ?? '';
          return polo.isEmpty ? null : polo;
        });
  }

  /// Salva o polo escolhido. Se o cadastro ainda não existir no banco,
  /// cria o cadastro completo de aluno.
  static Future<void> salvarPolo(String polo) async {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) {
      throw StateError('É necessário estar logado para salvar o polo.');
    }

    final ref = FirebaseDatabase.instance.ref('usuarios/${usuario.uid}');

    if ((await ref.get()).exists) {
      await ref.update({'polo': polo});
    } else {
      await ref.set({
        'nome': DadosUsuario.nome,
        'email': usuario.email,
        'polo': polo,
        'tipo': 'aluno',
      });
      await AuthService.entrarNoRanking(usuario.uid, DadosUsuario.nome);
    }
  }
}
