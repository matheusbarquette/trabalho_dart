/// Representa um Produto no sistema.
///
/// Cada produto possui um [id] gerado automaticamente, [nome], [preco] e [estoque].
class Produto {
  final int id;
  final String nome;
  final double preco;
  final int estoque;

  Produto({
    required this.id,
    required this.nome,
    required this.preco,
    required this.estoque,
  });

  /// Cria um [Produto] a partir de uma linha retornada pelo SQLite.
  factory Produto.fromRow(Map<String, Object?> row) {
    return Produto(
      id: row['id'] as int,
      nome: row['nome'] as String,
      preco: (row['preco'] as num).toDouble(),
      estoque: row['estoque'] as int,
    );
  }

  /// Converte o [Produto] para um mapa JSON para ser enviado como resposta HTTP.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'preco': preco,
      'estoque': estoque,
    };
  }
}
