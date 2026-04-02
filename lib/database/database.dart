import 'package:sqlite3/sqlite3.dart';

/// Gerencia a conexão com o banco de dados SQLite e a criação das tabelas.
class AppDatabase {
  final Database _db;

  AppDatabase._(this._db);

  /// Abre (ou cria) o arquivo de banco de dados em [caminho] e inicializa as tabelas.
  factory AppDatabase.open(String caminho) {
    final db = sqlite3.open(caminho);
    _criarTabelas(db);
    return AppDatabase._(db);
  }

  /// Expõe a conexão para os repositórios.
  Database get db => _db;

  /// Fecha a conexão com o banco. Deve ser chamado ao encerrar o servidor.
  void fechar() => _db.dispose();

  static void _criarTabelas(Database db) {
    db.execute('''
      CREATE TABLE IF NOT EXISTS produtos (
        id      INTEGER PRIMARY KEY AUTOINCREMENT,
        nome    TEXT    NOT NULL,
        preco   REAL    NOT NULL,
        estoque INTEGER NOT NULL
      )
    ''');
  }
}
