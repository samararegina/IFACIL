import 'package:app_ifacil/Aluno/aluno_routes.dart';
import 'package:app_ifacil/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]).then((_) {
    runApp(const MyApp());
  });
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
      initialRoute: AlunoRoutes.entrar,
    );
  }
}
