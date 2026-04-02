/// Exceção base da aplicação.
abstract class AppException implements Exception {
  final String mensagem;
  const AppException(this.mensagem);
}

/// Lançada quando um recurso não é encontrado pelo ID informado.
class NotFoundException extends AppException {
  const NotFoundException(super.mensagem);
}

/// Lançada quando os dados enviados pelo cliente são inválidos ou incompletos.
class ValidationException extends AppException {
  const ValidationException(super.mensagem);
}
