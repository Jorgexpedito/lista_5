import '../models/produto.dart';

class CarrinhoDeCompras {
  final List<Produto> _itens = [];

  void adicionarProduto(Produto p) => _itens.add(p);

  double calcularTotal() => _itens.fold(0.0, (s, p) => s + p.preco);

  void exibirCarrinho() { /* itera e printa nome/preço + total */ }

  Map<String,dynamic> toJson() => {
    'itens': _itens.map((p) => p.toJson()).toList()
  };
}
