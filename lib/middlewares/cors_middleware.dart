import 'package:shelf/shelf.dart';

/// Middleware que adiciona headers CORS a todas as respostas.
///
/// Necessário para que clientes em domínios diferentes (ex: Flutter Web)
/// consigam acessar a API sem bloqueio do browser.
Middleware corsMiddleware() {
  const corsHeaders = {
    'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
    'Access-Control-Allow-Headers': 'Content-Type, Authorization',
  };

  return (Handler handler) {
    return (Request request) async {
      // Requisições OPTIONS são preflight do CORS — responde direto com 200
      if (request.method == 'OPTIONS') {
        return Response.ok('', headers: corsHeaders);
      }

      final response = await handler(request);
      return response.change(headers: corsHeaders);
    };
  };
}
