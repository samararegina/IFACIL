import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';

/// Indicador de carregamento usado enquanto os dados do banco chegam.
class Carregando extends StatelessWidget {
  const Carregando({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 32),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

/// Mensagem para listas vazias ou com erro (ícone + texto).
class EstadoVazio extends StatelessWidget {
  const EstadoVazio({
    super.key,
    required this.icone,
    required this.mensagem,
  }) : detalhe = null;

  /// Mensagem padrão quando não foi possível ler o banco.
  ///
  /// [detalhe] é o erro técnico: só aparece com o app em modo debug
  /// (`flutter run`), para ajudar a descobrir o problema.
  const EstadoVazio.erro({super.key, this.detalhe})
    : icone = Icons.cloud_off_outlined,
      mensagem =
          'Não foi possível carregar os dados. Verifique sua conexão e '
          'tente novamente.';

  final IconData icone;
  final String mensagem;
  final Object? detalhe;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      child: Column(
        children: [
          Icon(icone, size: 48, color: AppColors.textoSecundario),
          const SizedBox(height: 12),
          Text(
            mensagem,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.textoSecundario),
          ),
          if (kDebugMode && detalhe != null) ...[
            const SizedBox(height: 8),
            Text(
              '$detalhe',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: AppColors.vermelho),
            ),
          ],
        ],
      ),
    );
  }
}
