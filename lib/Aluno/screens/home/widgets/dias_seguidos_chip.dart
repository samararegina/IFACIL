import 'package:app_ifacil/Aluno/services/desempenho_service.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/theme/app_raio.dart';
import 'package:flutter/material.dart';

/// Chip da barra do Início com os dias seguidos de estudo (do banco).
class DiasSeguidosChip extends StatefulWidget {
  const DiasSeguidosChip({super.key});

  @override
  State<DiasSeguidosChip> createState() => _DiasSeguidosChipState();
}

class _DiasSeguidosChipState extends State<DiasSeguidosChip> {
  late final Stream<int> _dias = DesempenhoService.acompanharDiasSeguidos();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: _dias,
      builder: (context, snapshot) {
        final dias = snapshot.data ?? 0;
        return Chip(
          avatar: const Icon(
            Icons.local_fire_department,
            color: AppColors.laranja,
          ),
          label: Text(dias == 1 ? '1 dia' : '$dias dias'),
          labelStyle: const TextStyle(color: AppColors.texto),
          backgroundColor: Colors.white,
          side: BorderSide.none,
          shape: AppRaio.forma,
        );
      },
    );
  }
}
