import 'package:flutter/material.dart';

/// Mostra um aviso rápido na parte de baixo da tela.
void mostrarAviso(BuildContext context, String mensagem) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(mensagem)));
}

/// Aviso padrão para funções que ainda não foram feitas.
void mostrarEmBreve(BuildContext context, String recurso) {
  mostrarAviso(context, '$recurso: em breve');
}
