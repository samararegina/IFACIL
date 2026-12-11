import 'package:app_ifacil/Aluno/utils/dados_usuario.dart';
import 'package:app_ifacil/Aluno/widgets/avatar_iniciais.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// Foto de perfil do aluno logado.
///
/// Usa a foto da conta Google, quando existir. Senão (ou se a foto não
/// carregar), mostra as iniciais do nome.
class AvatarUsuario extends StatelessWidget {
  const AvatarUsuario({
    super.key,
    this.raio = 20,
    this.cor = Colors.white,
    this.corTexto = AppColors.verde,
  });

  final double raio;

  /// Cores usadas quando não há foto (fundo e iniciais).
  final Color cor;
  final Color corTexto;

  @override
  Widget build(BuildContext context) {
    final iniciais = AvatarIniciais(
      iniciais: DadosUsuario.iniciais,
      raio: raio,
      cor: cor,
      corTexto: corTexto,
    );

    final foto = FirebaseAuth.instance.currentUser?.photoURL;
    if (foto == null || foto.isEmpty) return iniciais;

    return ClipOval(
      child: Image.network(
        foto,
        width: raio * 2,
        height: raio * 2,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => iniciais,
      ),
    );
  }
}
