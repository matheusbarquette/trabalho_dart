import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import '../exceptions/app_exception.dart';
import '../helpers/http_helpers.dart';
import '../services/produto_service.dart';

/// Registra todas as rotas de Produto no [router] recebido.
void registrarRotasProduto(Router router, ProdutoService service) {
  router.get('/produtos', (Request req) => _listarTodos(service));
  router.get('/produtos/<id>', (Request req, String id) => _buscarPorId(id, service));
  router.post('/produtos', (Request req) async => _criar(await lerBody(req), service));
  router.put('/produtos/<id>', (Request req, String id) async => _atualizar(id, await lerBody(req), service));
  router.delete('/produtos/<id>', (Request req, String id) => _remover(id, service));
}

// ---------------------------------------------------------------------------
// Handlers — sem lógica: traduzem requisição em chamada de service e
// mapeiam o resultado (ou exceção) para uma Response HTTP.
// ---------------------------------------------------------------------------

Response _listarTodos(ProdutoService service) {
  final lista = service.listarTodos().map((p) => p.toJson()).toList();
  return jsonResponse(lista);
}

Response _buscarPorId(String id, ProdutoService service) {
  try {
    return jsonResponse(service.buscarPorId(int.parse(id)).toJson());
  } on FormatException {
    return erro400('ID inválido: "$id" não é um número inteiro.');
  } on NotFoundException catch (e) {
    return erro404(e.mensagem);
  }
}

Response _criar(Map<String, dynamic> body, ProdutoService service) {
  try {
    return jsonResponse(service.criar(body).toJson(), statusCode: 201);
  } on ValidationException catch (e) {
    return erro400(e.mensagem);
  }
}

Response _atualizar(String id, Map<String, dynamic> body, ProdutoService service) {
  try {
    return jsonResponse(service.atualizar(int.parse(id), body).toJson());
  } on FormatException {
    return erro400('ID inválido: "$id" não é um número inteiro.');
  } on NotFoundException catch (e) {
    return erro404(e.mensagem);
  } on ValidationException catch (e) {
    return erro400(e.mensagem);
  }
}

Response _remover(String id, ProdutoService service) {
  try {
    service.remover(int.parse(id));
    return Response(204);
  } on FormatException {
    return erro400('ID inválido: "$id" não é um número inteiro.');
  } on NotFoundException catch (e) {
    return erro404(e.mensagem);
  }
}
