import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/Aluno/data/polos.dart';
import 'package:app_ifacil/Aluno/screens/auth/widgets/auth_layout.dart';
import 'package:app_ifacil/Aluno/screens/auth/widgets/campo_senha.dart';
import 'package:app_ifacil/Aluno/screens/auth/widgets/entrar_com_google.dart';
import 'package:app_ifacil/Aluno/services/auth_service.dart';
import 'package:app_ifacil/core/theme/app_colors.dart';
import 'package:app_ifacil/core/utils/validadores.dart';
import 'package:app_ifacil/widgets/button.dart';
import 'package:app_ifacil/widgets/greenbutton.dart';
import 'package:app_ifacil/widgets/text_input.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

/// Cadastro de um novo aluno.
class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _formKey = GlobalKey<FormState>();
  final _senha = TextEditingController();
  final _nome = TextEditingController();
  final _email = TextEditingController();
  String? _polo;
  bool _carregando = false;

  @override
  void dispose() {
    _senha.dispose();
    _nome.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _criarConta() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _carregando = true);

    try {
      final credencial =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _email.text.trim(),
        password: _senha.text,
      );

      final usuario = credencial.user;
      if (usuario == null) {
        throw Exception('Não foi possível obter o usuário criado.');
      }

      await usuario.updateDisplayName(_nome.text.trim());

      await FirebaseDatabase.instance
          .ref('usuarios/${usuario.uid}')
          .set({
        'nome': _nome.text.trim(),
        'email': _email.text.trim(),
        'polo': _polo,
        'tipo': 'aluno'
      });

      // Já entra no ranking com 0 pontos.
      await AuthService.entrarNoRanking(usuario.uid, _nome.text.trim());

      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        AlunoRoutes.home,
        (_) => false,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      final mensagem = switch (e.code) {
        'email-already-in-use' => 'Este e-mail já está cadastrado.',
        'invalid-email' => 'O e-mail informado é inválido.',
        'weak-password' => 'A senha é muito fraca.',
        'operation-not-allowed' => 'O cadastro por e-mail está desativado.',
        'network-request-failed' => 'Verifique sua conexão com a internet.',
        _ => 'Não foi possível criar a conta. Tente novamente.',
      };

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(mensagem)));
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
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
              TextInputField(
                label: 'Nome completo',
                icone: Icons.person_outline,
                controller: _nome,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                validator: Validadores.obrigatorio,
              ),
              const SizedBox(height: 16),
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
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              CampoSenha(
                label: 'Confirmar senha',
                validator: (valor) =>
                    Validadores.confirmarSenha(valor, _senha.text),
                onSubmitted: (_) => _criarConta(),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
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
            ],
          ),
        ),
        const SizedBox(height: 24),
        Greenbutton(
          label: 'Criar conta',
          carregando: _carregando,
          onPressed: _criarConta,
        ),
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
          onPressed: () => entrarComGoogle(context),
        ),
      ],
    );
  }
}
