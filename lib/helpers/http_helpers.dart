import 'dart:convert';
import 'package:shelf/shelf.dart';
import '../exceptions/app_exception.dart';

/// Lê e decodifica o body JSON da requisição.
///
/// Lança [ValidationException] se o body estiver ausente ou mal formatado.
Future<Map<String, dynamic>> lerBody(Request request) async {
  try {
    final raw = await request.readAsString();
    if (raw.isEmpty) throw const ValidationException('Body ausente.');
    return jsonDecode(raw) as Map<String, dynamic>;
  } on ValidationException {
    rethrow;
  } catch (_) {
    throw const ValidationException('Body inválido: envie um JSON válido.');
  }
}

/// Resposta JSON com [statusCode] informado (padrão 200).
Response jsonResponse(Object data, {int statusCode = 200}) => Response(
      statusCode,
      body: jsonEncode(data),
      headers: {'Content-Type': 'application/json'},
    );

/// Resposta 400 Bad Request com mensagem de erro.
Response erro400(String mensagem) => Response(
      400,
      body: jsonEncode({'erro': mensagem}),
      headers: {'Content-Type': 'application/json'},
    );

/// Resposta 404 Not Found com mensagem de erro.
Response erro404(String mensagem) => Response.notFound(
      jsonEncode({'erro': mensagem}),
      headers: {'Content-Type': 'application/json'},
    );

/// Resposta 401 Unauthorized com mensagem de erro.
Response erro401(String mensagem) => Response.unauthorized(
      jsonEncode({'erro': mensagem}),
      headers: {'Content-Type': 'application/json'},
    );
