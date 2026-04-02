import 'package:shelf/shelf.dart';
import '../helpers/http_helpers.dart';

/// Token fixo aceito pela API.
///
/// Em produção, isso viria de uma variável de ambiente ou cofre de segredos.
const _tokenValido = 'minha-api-token-secreta';

/// Middleware de autenticação por Bearer Token.
///
/// Toda requisição deve incluir o header:
///   Authorization: Bearer minha-api-token-secreta
///
/// Retorna 401 Unauthorized se o token estiver ausente ou incorreto.
Middleware authMiddleware() {
  return (Handler handler) {
    return (Request request) {
      final authHeader = request.headers['authorization'] ?? '';

      if (!authHeader.startsWith('Bearer ')) {
        return erro401('Token ausente. Inclua o header: Authorization: Bearer <token>');
      }

      final token = authHeader.substring('Bearer '.length);

      if (token != _tokenValido) {
        return erro401('Token inválido.');
      }

      return handler(request);
    };
  };
}
