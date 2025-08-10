class GerenciadorEstoque {
  final Map<String,int> _estoque = {};

  void adicionar(String codigo, int qtd) => _estoque[codigo] = (_estoque[codigo] ?? 0) + qtd;
  bool temNoEstoque(String codigo) => (_estoque[codigo] ?? 0) > 0;
  int quantidade(String codigo) => _estoque[codigo] ?? 0;

  void mostrarInventario() {
    print('--- Inventário Atual ---');
    _estoque.forEach((k,v) => print('[$k]: $v unidades'));
    print('------------------------');
  }
}
