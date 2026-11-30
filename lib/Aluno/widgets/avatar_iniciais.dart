import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Avatar redondo com as iniciais do nome (ex.: "JS").
class AvatarIniciais extends StatelessWidget {
  const AvatarIniciais({
    super.key,
    required this.iniciais,
    this.raio = 20,
    this.cor = AppColors.verde,
    this.corTexto = Colors.white,
  });

  final String iniciais;
  final double raio;
  final Color cor;
  final Color corTexto;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: raio,
      backgroundColor: cor,
      child: Text(
        iniciais,
        style: TextStyle(
          color: corTexto,
          fontSize: raio * 0.7,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
