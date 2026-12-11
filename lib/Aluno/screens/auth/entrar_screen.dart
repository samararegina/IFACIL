import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/screens/auth/widgets/auth_layout.dart';
import 'package:app_ifacil/Aluno/screens/auth/widgets/campo_senha.dart';
import 'package:app_ifacil/Aluno/screens/auth/widgets/entrar_com_google.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/utils/avisos.dart';
import 'package:app_ifacil/core/utils/validadores.dart';
import 'package:app_ifacil/widgets/button.dart';
import 'package:app_ifacil/widgets/greenbutton.dart';
import 'package:app_ifacil/widgets/text_input.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Login do aluno com e-mail e senha.
class EntrarScreen extends StatefulWidget {
  const EntrarScreen({super.key});

  @override
  State<EntrarScreen> createState() => _EntrarScreenState();
}

class _EntrarScreenState extends State<EntrarScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _senha = TextEditingController();
  bool _carregando = false;

  @override
  void dispose() {
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

Future<void> _entrar() async {
  if (!_formKey.currentState!.validate()) return;

  setState(() => _carregando = true);

  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: _email.text.trim(),
      password: _senha.text,
    );

    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      AlunoRoutes.home,
      (_) => false,
    );
  } on FirebaseAuthException catch (e) {
    if (!mounted) return;

    final mensagem = switch (e.code) {
      'invalid-email' => 'O e-mail informado é inválido.',
      'user-not-found' || 'wrong-password' || 'invalid-credential' =>
        'E-mail ou senha incorretos.',
      'user-disabled' => 'Esta conta foi desativada.',
      'too-many-requests' =>
        'Muitas tentativas. Aguarde um pouco e tente novamente.',
      'network-request-failed' => 'Verifique sua conexão com a internet.',
      _ => 'Não foi possível entrar. Tente novamente.',
    };

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensagem)),
    );
  } finally {
    if (mounted) setState(() => _carregando = false);
  }
}

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      titulo: 'Bem-vindo ao IFácil',
      subtitulo: 'Entre para continuar seus estudos',
      children: [
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextInputField(
                label: 'E-mail',
                icone: Icons.email_outlined,
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: Validadores.email,
              ),
              const SizedBox(height: 16),
              CampoSenha(
                controller: _senha,
                validator: Validadores.senha,
                onSubmitted: (_) => _entrar(),
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => mostrarEmBreve(context, 'Recuperar senha'),
            child: const Text('Esqueci a senha'),
          ),
        ),
        const SizedBox(height: 8),
        Greenbutton(
          label: 'Entrar',
          carregando: _carregando,
          onPressed: _entrar,
        ),
        const DivisorOu(),
        SocialButton(
          iconName: 'google',
          label: 'Continuar com Google',
          onPressed: () => entrarComGoogle(context),
        ),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text(
              'Não tem uma conta?',
              style: TextStyle(color: AppColors.textoSecundario),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pushNamed(context, AlunoRoutes.cadastro),
              child: const Text('Criar conta'),
            ),
          ],
        ),
      ],
    );
  }
}
