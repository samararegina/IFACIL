import 'package:app_ifacil/Aluno/models/material_estudo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

/// Lê os materiais (PDFs e vídeos) cadastrados pelos professores.
class MateriaisService {
  /// Todos os materiais, do mais novo para o mais antigo. Atualiza
  /// sozinho quando o professor adiciona um material.
  static Stream<List<MaterialEstudo>> acompanharMateriais() {
    return FirebaseDatabase.instance.ref('materiais').onValue.map((evento) {
      final materiais = [
        for (final filho in evento.snapshot.children)
          ?MaterialEstudo.doBanco(filho.key ?? '', filho.value),
      ];
      materiais.sort((a, b) => b.data.compareTo(a.data));
      return materiais;
    });
  }

  /// Ids dos materiais que o aluno já abriu.
  static Stream<Set<String>> acompanharLidos() {
    final usuario = FirebaseAuth.instance.currentUser;
    if (usuario == null) return Stream.value(const {});

    return FirebaseDatabase.instance
        .ref('usuarios/${usuario.uid}/materiaisLidos')
        .onValue
        .map((evento) => {
              for (final filho in evento.snapshot.children)
                if (filho.key != null) filho.key!,
            });
  }
}
