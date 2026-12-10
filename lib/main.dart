import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:app_ifacil/Aluno/screens/auth/entrar_screen.dart';
import 'package:app_ifacil/Aluno/screens/shell/aluno_shell.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.immersiveSticky,
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IFácil',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.claro,
      // Rotas do aluno (veja lib/Aluno/aluno_routes.dart).
      routes: AlunoRoutes.rotas,
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return const Scaffold(
            body: Center(
              child: Text('Não foi possível verificar sua sessão.'),
            ),
          );
        }

        return snapshot.data == null
            ? const EntrarScreen()
            : const AlunoShell();
      },
    );
  }
}
