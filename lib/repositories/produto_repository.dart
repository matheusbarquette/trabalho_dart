import 'package:sqlite3/sqlite3.dart';
import '../models/produto.dart';

/// Responsável pelo acesso ao banco de dados para a entidade Produto.
///
/// Executa as queries SQL e converte os resultados em objetos [Produto].
/// Não contém regras de negócio — isso é responsabilidade do service.
class ProdutoRepository {
  final Database _db;

  ProdutoRepository(this._db);

  /// Retorna todos os produtos do banco.
  List<Produto> listarTodos() {
    return _db
        .select('SELECT * FROM produtos ORDER BY id')
        .map(Produto.fromRow)
        .toList();
  }

  /// Busca um produto pelo [id]. Retorna null se não encontrar.
  Produto? buscarPorId(int id) {
    final rows = _db.select('SELECT * FROM produtos WHERE id = ?', [id]);
    return rows.isEmpty ? null : Produto.fromRow(rows.first);
  }

  /// Insere um novo produto e retorna o objeto com o ID gerado pelo SQLite.
  Produto criar({
    required String nome,
    required double preco,
    required int estoque,
  }) {
    _db.execute(
      'INSERT INTO produtos (nome, preco, estoque) VALUES (?, ?, ?)',
      [nome, preco, estoque],
    );
    return buscarPorId(_db.lastInsertRowId)!;
  }

  /// Atualiza os dados de um produto existente e retorna o objeto atualizado.
  Produto atualizar(
    int id, {
    required String nome,
    required double preco,
    required int estoque,
  }) {
    _db.execute(
      'UPDATE produtos SET nome = ?, preco = ?, estoque = ? WHERE id = ?',
      [nome, preco, estoque, id],
    );
    return buscarPorId(id)!;
  }

  /// Remove um produto pelo [id].
  void remover(int id) {
    _db.execute('DELETE FROM produtos WHERE id = ?', [id]);
  }
}
