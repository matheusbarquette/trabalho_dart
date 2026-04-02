import '../exceptions/app_exception.dart';
import '../models/produto.dart';
import '../repositories/produto_repository.dart';

/// Responsável pela lógica de negócio da entidade Produto.
///
/// Valida os dados recebidos e delega a persistência ao [ProdutoRepository].
/// Lança [NotFoundException] quando um ID não existe e
/// [ValidationException] quando os dados enviados são inválidos.
class ProdutoService {
  final ProdutoRepository _repository;

  ProdutoService(this._repository);

  /// Retorna todos os produtos cadastrados.
  List<Produto> listarTodos() => _repository.listarTodos();

  /// Busca um produto pelo [id].
  ///
  /// Lança [NotFoundException] se o produto não existir.
  Produto buscarPorId(int id) {
    final produto = _repository.buscarPorId(id);
    if (produto == null) throw NotFoundException('Produto com id $id não encontrado.');
    return produto;
  }

  /// Cria um novo produto a partir dos dados do [body].
  ///
  /// Lança [ValidationException] se algum campo obrigatório estiver ausente ou inválido.
  Produto criar(Map<String, dynamic> body) {
    _validarCampos(body);

    return _repository.criar(
      nome: body['nome'] as String,
      preco: (body['preco'] as num).toDouble(),
      estoque: body['estoque'] as int,
    );
  }

  /// Atualiza os dados de um produto existente pelo [id].
  ///
  /// Lança [NotFoundException] se o produto não existir.
  /// Lança [ValidationException] se os dados forem inválidos.
  Produto atualizar(int id, Map<String, dynamic> body) {
    buscarPorId(id); // lança NotFoundException se não existir
    _validarCampos(body);

    return _repository.atualizar(
      id,
      nome: body['nome'] as String,
      preco: (body['preco'] as num).toDouble(),
      estoque: body['estoque'] as int,
    );
  }

  /// Remove um produto pelo [id].
  ///
  /// Lança [NotFoundException] se o produto não existir.
  void remover(int id) {
    buscarPorId(id); // lança NotFoundException se não existir
    _repository.remover(id);
  }

  // ---------------------------------------------------------------------------
  // Validação
  // ---------------------------------------------------------------------------

  void _validarCampos(Map<String, dynamic> body) {
    if (body['nome'] == null || body['nome'].toString().trim().isEmpty) {
      throw ValidationException('O campo "nome" é obrigatório.');
    }
    if (body['preco'] == null || body['preco'] is! num) {
      throw ValidationException('O campo "preco" é obrigatório e deve ser numérico.');
    }
    if (body['estoque'] == null || body['estoque'] is! int) {
      throw ValidationException('O campo "estoque" é obrigatório e deve ser inteiro.');
    }
  }
}
