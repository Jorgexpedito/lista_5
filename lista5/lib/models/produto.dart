abstract class Produto {
  String _codigo;
  String _nome;
  double _preco;
  static int totalDeProdutos = 0;

  Produto({required String codigo, required String nome, required double preco})
      : _codigo = codigo, _nome = nome, _preco = preco {
    totalDeProdutos++;
  }

  String get codigo => _codigo;
  String get nome => _nome;
  double get preco => _preco;

  set novoPreco(double valor) {
    if (valor > 0) _preco = valor;
    else print('Erro: preço inválido.');
  }

  void exibirDetalhes() { /* imprime código, nome, preço */ }

  String get tipo;                    // obrigatório nas subclasses
  Map<String, dynamic> toJson();      // obrigatório nas subclasses
}
