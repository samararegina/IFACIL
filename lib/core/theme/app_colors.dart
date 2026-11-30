import 'package:flutter/material.dart';

/// Cores oficiais do IFMA (Manual de Identidade Visual) e tons de apoio.
///
/// Use sempre estas constantes em vez de escrever cores soltas nas telas.
abstract final class AppColors {
  // Primárias do manual do IFMA
  static const verde = Color(0xFF2F9E41); // PANTONE 362 C
  static const vermelho = Color(0xFFCD191E); // PANTONE 187 C
  static const azul = Color(0xFF2D2D87);
  static const preto = Color(0xFF000000);

  // Tons claros (fundos de etiquetas, ícones e destaques)
  static const verdeClaro = Color(0xFFE6F4EA);
  static const azulClaro = Color(0xFFE8E8F5);
  static const vermelhoClaro = Color(0xFFFBE8E8);

  // Destaques (missão do dia, conquistas, medalhas)
  static const laranja = Color(0xFFF5A623);
  static const laranjaClaro = Color(0xFFFFF4E0);
  static const prata = Color(0xFF9E9E9E);
  static const bronze = Color(0xFFCD7F32);

  // Neutros
  static const fundo = Colors.white;
  static const cartao = Color(0xFFF2F2F2); // cinza dos cards do app do IFMA
  static const borda = Color(0xFFDADADA);
  static const texto = Color(0xFF212121);
  static const textoSecundario = Color(0xFF616161);
}
