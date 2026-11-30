import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

enum EstadoAlternativa { normal, correta, errada }

/// Uma alternativa de questão (A, B, C, D) que pode ser tocada.
///
/// Depois de responder, use [estado] para pintar de verde (correta)
/// ou vermelho (errada).
class AlternativaTile extends StatelessWidget {
  const AlternativaTile({
    super.key,
    required this.letra,
    required this.texto,
    this.selecionada = false,
    this.estado = EstadoAlternativa.normal,
    this.onTap,
  });

  final String letra;
  final String texto;
  final bool selecionada;
  final EstadoAlternativa estado;

  /// null = não dá para tocar (ex.: questão já respondida).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final destacada = selecionada || estado != EstadoAlternativa.normal;

    final cor = switch (estado) {
      EstadoAlternativa.correta => AppColors.verde,
      EstadoAlternativa.errada => AppColors.vermelho,
      EstadoAlternativa.normal =>
        selecionada ? AppColors.verde : AppColors.borda,
    };

    final fundo = switch (estado) {
      EstadoAlternativa.correta => AppColors.verdeClaro,
      EstadoAlternativa.errada => AppColors.vermelhoClaro,
      EstadoAlternativa.normal =>
        selecionada ? AppColors.verdeClaro : Colors.white,
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: fundo,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRaio.borda,
          side: BorderSide(color: cor, width: destacada ? 2 : 1),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: destacada ? cor : AppColors.cartao,
                  child: Text(
                    letra,
                    style: TextStyle(
                      color: destacada ? Colors.white : AppColors.texto,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(texto)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
