import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:app_ifacil/core/theme/app_tamanhos.dart';
import 'package:flutter/material.dart';

/// Tema do app seguindo a identidade visual do IFMA.
///
/// Os widgets prontos do Flutter (AppBar, Card, FilledButton, TextField...)
/// pegam o estilo daqui, então as telas quase não precisam de estilo próprio.
abstract final class AppTheme {
  static const _fonte = 'Google';

  static ThemeData get claro {
    final cores = ColorScheme.fromSeed(
      seedColor: AppColors.verde,
      primary: AppColors.verde,
      onPrimary: Colors.white,
      secondary: AppColors.azul,
      onSecondary: Colors.white,
      error: AppColors.vermelho,
      surface: AppColors.fundo,
    );

    const bordaCampo = OutlineInputBorder(
      borderRadius: AppRaio.borda,
      borderSide: BorderSide(color: AppColors.borda),
    );

    // Mesmo arredondamento em todo o app (veja app_raio.dart).
    const cantos = AppRaio.forma;

    return ThemeData(
      useMaterial3: true,
      colorScheme: cores,
      fontFamily: _fonte,
      scaffoldBackgroundColor: AppColors.fundo,

      // Barra superior verde, igual ao app da instituição.
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.verde,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: _fonte,
          fontSize: 22,
          color: Colors.white,
        ),
      ),

      // Cards cinza-claro sem sombra, igual ao app da instituição.
      cardTheme: const CardThemeData(
        color: AppColors.cartao,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: cantos,
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.verde,
          foregroundColor: Colors.white,
          minimumSize: const Size(64, 50),
          shape: cantos,
          textStyle: const TextStyle(
            fontFamily: _fonte,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.verde,
          minimumSize: const Size(64, 50),
          side: const BorderSide(color: AppColors.verde),
          shape: cantos,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.verde),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: bordaCampo,
        enabledBorder: bordaCampo,
        focusedBorder: bordaCampo.copyWith(
          borderSide: const BorderSide(color: AppColors.verde, width: 2),
        ),
        // Mesmo espaço interno dos botões: campo e botão com a mesma altura.
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: AppTamanhos.paddingVerticalCampo,
        ),
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.verde,
        linearTrackColor: AppColors.borda,
      ),

      dividerTheme: const DividerThemeData(
        color: AppColors.borda,
        space: 1,
        thickness: 1,
      ),

      // Barra de navegação de baixo: nomes sempre visíveis. O item
      // selecionado fica verde, em negrito e com um traço verde em cima
      // do ícone (como no app do BB, mas com as cores do IFMA).
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        elevation: 0, // sem sombra: só uma linha em cima (no AlunoShell)
        surfaceTintColor: Colors.transparent,
        height: 72,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        // Sem "pílula" de fundo: o destaque é só o traço verde em cima.
        indicatorColor: Colors.transparent,
        indicatorShape: const Border(
          top: BorderSide(color: AppColors.verde, width: 3),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (estados) => IconThemeData(
            size: 26,
            color: estados.contains(WidgetState.selected)
                ? AppColors.verde
                : AppColors.textoSecundario,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith((estados) {
          final selecionado = estados.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: _fonte,
            fontSize: 12,
            fontWeight: selecionado ? FontWeight.w700 : FontWeight.w500,
            color: selecionado ? AppColors.verde : AppColors.textoSecundario,
          );
        }),
      ),

      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: cantos,
      ),

      chipTheme: const ChipThemeData(shape: cantos, side: BorderSide.none),

      dialogTheme: const DialogThemeData(shape: cantos),

      // Janelas que sobem de baixo: arredonda só em cima.
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRaio.padrao),
          ),
        ),
      ),

      // Menu lateral (abre pela direita): arredonda só o lado de dentro.
      drawerTheme: const DrawerThemeData(
        endShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(AppRaio.padrao),
          ),
        ),
      ),
    );
  }
}
