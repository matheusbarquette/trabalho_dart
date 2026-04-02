import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';
import 'package:api/database/database.dart';
import 'package:api/helpers/http_helpers.dart';
import 'package:api/middlewares/auth_middleware.dart';
import 'package:api/middlewares/cors_middleware.dart';
import 'package:api/repositories/produto_repository.dart';
import 'package:api/routes/produto_routes.dart';
import 'package:api/services/produto_service.dart';

void main() async {
  // Abre o banco de dados (cria o arquivo se não existir)
  final database = AppDatabase.open('produtos.db');
  final repository = ProdutoRepository(database.db);
  final produtoService = ProdutoService(repository);

  final router = Router();

  router.get('/', (Request req) => Response.ok('API de Produtos está rodando!'));
  registrarRotasProduto(router, produtoService);
  router.all('/<ignored|.*>', (Request req) => erro404('Rota não encontrada.'));

  final handler = Pipeline()
      .addMiddleware(logRequests())
      .addMiddleware(corsMiddleware())
      .addMiddleware(authMiddleware())
      .addHandler(router.call);

  const porta = 8080;
  await io.serve(handler, InternetAddress.anyIPv4, porta);
  print('Servidor rodando em http://localhost:$porta');
  print('Banco de dados: produtos.db');
}
