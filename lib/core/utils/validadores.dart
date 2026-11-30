/// Validações simples para os formulários (use no `validator:` dos campos).
abstract final class Validadores {
  static String? obrigatorio(String? valor) {
    if (valor == null || valor.trim().isEmpty) return 'Campo obrigatório';
    return null;
  }

  static String? email(String? valor) {
    if (valor == null || valor.trim().isEmpty) return 'Informe seu e-mail';
    final valido = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(valor.trim());
    return valido ? null : 'E-mail inválido';
  }

  static String? senha(String? valor) {
    if (valor == null || valor.isEmpty) return 'Informe sua senha';
    if (valor.length < 6) return 'A senha precisa ter pelo menos 6 caracteres';
    return null;
  }

  /// Confere se a confirmação é igual à senha digitada.
  static String? confirmarSenha(String? valor, String senha) {
    if (valor == null || valor.isEmpty) return 'Confirme sua senha';
    if (valor != senha) return 'As senhas não são iguais';
    return null;
  }
}
