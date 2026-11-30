import 'package:flutter/material.dart';

/// Arredondamento único do app. Todos os cards, botões, campos, etiquetas,
/// chips e ícones usam este mesmo valor, para ficar tudo uniforme.
///
/// 10 é o mesmo valor que os widgets compartilhados do projeto já usam
/// (Greenbutton, SocialButton, BgButton e TextInputField).
abstract final class AppRaio {
  static const double padrao = 10;

  /// Para `borderRadius:` (BoxDecoration, Material, InkWell...).
  static const borda = BorderRadius.all(Radius.circular(padrao));

  /// Para `shape:` (Card, Chip, ListTile, botões, diálogos...).
  static const forma = RoundedRectangleBorder(borderRadius: borda);
}
