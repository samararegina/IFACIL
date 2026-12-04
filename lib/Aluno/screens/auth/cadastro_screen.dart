import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/screens/auth/widgets/auth_layout.dart';
import 'package:app_ifacil/Aluno/screens/auth/widgets/campo_senha.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/utils/avisos.dart';
import 'package:app_ifacil/core/utils/validadores.dart';
import 'package:app_ifacil/widgets/button.dart';
import 'package:app_ifacil/widgets/greenbutton.dart';
import 'package:app_ifacil/widgets/text_input.dart';
import 'package:flutter/material.dart';


/// Cadastro de um novo aluno.
class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _senha = TextEditingController();

  @override
  void dispose() {
    _senha.dispose();
    super.dispose();
  }

  void _criarConta() {
    if (!_formKey.currentState!.validate()) return;
    // Aqui entra o cadastro real depois.
    Navigator.pushNamedAndRemoveUntil(context, AlunoRoutes.home, (_) => false);
  }

  void _irParaLogin() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(context, AlunoRoutes.entrar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      titulo: 'IFácil',
      subtitulo: 'Crie sua conta',
      children: [
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const TextInputField(
                label: 'Nome completo',
                icone: Icons.person_outline,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                validator: Validadores.obrigatorio,
              ),
              const SizedBox(height: 16),
              const TextInputField(
                label: 'E-mail',
                icone: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: Validadores.email,
              ),
              const SizedBox(height: 16),
              CampoSenha(
                controller: _senha,
                validator: Validadores.senha,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              CampoSenha(
                label: 'Confirmar senha',
                validator: (valor) =>
                    Validadores.confirmarSenha(valor, _senha.text),
                onSubmitted: (_) => _criarConta(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Greenbutton(label: 'Criar conta', onPressed: _criarConta),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text(
              'Já tem conta?',
              style: TextStyle(color: AppColors.textoSecundario),
            ),
            TextButton(onPressed: _irParaLogin, child: const Text('Entrar')),
          ],
        ),
        const DivisorOu(),
        SocialButton(
          iconName: 'google',
          label: 'Cadastrar com Google',
          onPressed: () => mostrarEmBreve(context, 'Cadastro com Google'),
        ),
      ],
    );
  }
}
