import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/data/polos.dart';
import 'package:app_ifacil/Aluno/services/perfil_service.dart';
import 'package:app_ifacil/Aluno/utils/dados_usuario.dart';
import 'package:app_ifacil/Aluno/widgets/icone_destaque.dart';
import 'package:app_ifacil/Aluno/widgets/responsive_body.dart';
import 'package:app_ifacil/core/constants/app_assets.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/utils/avisos.dart';
import 'package:app_ifacil/widgets/greenbutton.dart';
import 'package:flutter/material.dart';

/// Pede o polo para quem ainda não tem um (ex.: primeiro acesso pelo
/// Google). Aparece no lugar do app até o aluno escolher.
class EscolherPoloScreen extends StatefulWidget {
  const EscolherPoloScreen({super.key});

  @override
  State<EscolherPoloScreen> createState() => _EscolherPoloScreenState();
}

class _EscolherPoloScreenState extends State<EscolherPoloScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _polo;
  bool _salvando = false;

  Future<void> _salvar() async {
    final polo = _polo;
    if (!_formKey.currentState!.validate() || polo == null) return;

    setState(() => _salvando = true);
    try {
      // Depois de salvar, o app abre sozinho (o AlunoShell fica sabendo).
      await PerfilService.salvarPolo(polo);
    } catch (_) {
      if (!mounted) return;
      mostrarAviso(context, 'Não foi possível salvar. Tente novamente.');
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

    return Scaffold(
      // Faixa verde com o logo do IFácil, igual ao Início.
      appBar: AppBar(
        toolbarHeight: 76,
        title: Row(
          children: [
            Image.asset(AppAssets.logoIfacil, height: 44),
            const SizedBox(width: 12),
            const Flexible(child: Text('Bem-vindo ao IFácil')),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: ResponsiveBody(
          larguraMaxima: 480,
          children: [
            const SizedBox(height: 8),
            const Center(
              child: IconeDestaque(
                icone: Icons.location_on_outlined,
                cor: AppColors.verde,
                tamanho: 64,
              ),
            ),
            Text(
              'Olá, ${DadosUsuario.primeiroNome}!',
              textAlign: TextAlign.center,
              style: textos.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const Text(
              'Para terminar seu cadastro, escolha o seu polo.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textoSecundario),
            ),
            Form(
              key: _formKey,
              child: DropdownButtonFormField<String>(
                initialValue: _polo,
                hint: const Text('Selecione seu polo'),
                items: [
                  for (final polo in Polos.lista)
                    DropdownMenuItem(value: polo, child: Text(polo)),
                ],
                onChanged: (valor) => setState(() => _polo = valor),
                validator: (valor) =>
                    valor == null ? 'Selecione seu polo' : null,
              ),
            ),
            // Mesmo botão das telas de login e cadastro: fica com a mesma
            // altura do campo de seleção acima.
            Greenbutton(
              label: 'Continuar',
              carregando: _salvando,
              onPressed: _salvar,
            ),
            TextButton(
              onPressed: () => AlunoRoutes.sair(context),
              child: const Text('Entrar com outra conta'),
            ),
          ],
        ),
      ),
    );
  }
}
