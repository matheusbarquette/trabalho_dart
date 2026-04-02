# API de Produtos — Dart + Shelf

API REST com CRUD completo de Produtos, construída em Dart usando o pacote Shelf.  
Desenvolvida como exemplo didático de boas práticas: separação em camadas, middlewares e tratamento de erros padronizado.

---

## Como rodar

```bash
# 1. Instalar dependências
dart pub get

# 2. Iniciar o servidor
dart run bin/server.dart
```

Servidor disponível em `http://localhost:8080`.

---

## Autenticação

Todas as rotas exigem um **Bearer Token** no header `Authorization`.

```
Authorization: Bearer minha-api-token-secreta
```

Requisições sem token ou com token inválido recebem `401 Unauthorized`.

---

## Endpoints

| Método   | Rota             | Descrição         | Status de sucesso |
|----------|------------------|-------------------|:-----------------:|
| `GET`    | `/produtos`      | Listar todos      | 200               |
| `GET`    | `/produtos/:id`  | Buscar por ID     | 200               |
| `POST`   | `/produtos`      | Criar novo        | 201               |
| `PUT`    | `/produtos/:id`  | Atualizar         | 200               |
| `DELETE` | `/produtos/:id`  | Remover           | 204               |

---

## Exemplos de uso

### Listar todos os produtos

```http
GET /produtos
Authorization: Bearer minha-api-token-secreta
```

**Resposta 200:**
```json
[
  { "id": 1, "nome": "Caderno", "preco": 12.90, "estoque": 100 }
]
```

---

### Buscar produto por ID

```http
GET /produtos/1
Authorization: Bearer minha-api-token-secreta
```

**Resposta 200:**
```json
{ "id": 1, "nome": "Caderno", "preco": 12.90, "estoque": 100 }
```

**Resposta 404:**
```json
{ "erro": "Produto com id 1 não encontrado." }
```

---

### Criar produto

```http
POST /produtos
Authorization: Bearer minha-api-token-secreta
Content-Type: application/json

{
  "nome": "Caderno",
  "preco": 12.90,
  "estoque": 100
}
```

**Resposta 201:**
```json
{ "id": 1, "nome": "Caderno", "preco": 12.90, "estoque": 100 }
```

**Resposta 400** (campo inválido):
```json
{ "erro": "O campo \"preco\" é obrigatório e deve ser numérico." }
```

---

### Atualizar produto

```http
PUT /produtos/1
Authorization: Bearer minha-api-token-secreta
Content-Type: application/json

{
  "nome": "Caderno A4",
  "preco": 18.50,
  "estoque": 80
}
```

**Resposta 200:**
```json
{ "id": 1, "nome": "Caderno A4", "preco": 18.50, "estoque": 80 }
```

---

### Remover produto

```http
DELETE /produtos/1
Authorization: Bearer minha-api-token-secreta
```

**Resposta 204:** sem body.

---

## Estrutura do projeto

```
api/
├── bin/
│   └── server.dart                   ← ponto de entrada e pipeline de middlewares
├── lib/
│   ├── exceptions/
│   │   └── app_exception.dart        ← NotFoundException, ValidationException
│   ├── helpers/
│   │   └── http_helpers.dart         ← lerBody(), jsonResponse(), erro400/401/404()
│   ├── middlewares/
│   │   ├── auth_middleware.dart      ← validação de Bearer Token
│   │   └── cors_middleware.dart      ← headers CORS
│   ├── models/
│   │   └── produto.dart              ← classe Produto: toJson(), fromJson(), copyWith()
│   ├── routes/
│   │   └── produto_routes.dart       ← handlers HTTP sem lógica de negócio
│   └── services/
│       └── produto_service.dart      ← CRUD, validação e dados em memória
├── postman/
│   └── collection.json               ← coleção pronta para importar no Postman
└── pubspec.yaml
```

---

## Importar no Postman

1. Abra o Postman → **Import**
2. Selecione `postman/collection.json`
3. A variável `{{base_url}}` já aponta para `http://localhost:8080`
4. Adicione o header `Authorization: Bearer minha-api-token-secreta` nas requisições

---

## Status HTTP utilizados

| Status | Significado               | Quando ocorre                          |
|--------|---------------------------|----------------------------------------|
| 200    | OK                        | Leitura ou atualização bem-sucedida    |
| 201    | Created                   | Recurso criado com sucesso             |
| 204    | No Content                | Exclusão bem-sucedida                  |
| 400    | Bad Request               | Dados inválidos ou ausentes no body    |
| 401    | Unauthorized              | Token ausente ou inválido              |
| 404    | Not Found                 | Recurso ou rota não encontrada         |
