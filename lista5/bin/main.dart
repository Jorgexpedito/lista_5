import 'package:lista4/models/produto_eletronico.dart';
import 'package:lista4/models/produto_alimenticio.dart';
import 'package:lista4/services/gerenciador_estoque.dart';
import 'package:lista4/services/carrinho_de_compras.dart';
import 'package:lista4/utils/json_handler.dart';

void main() async {
  final estoque = GerenciadorEstoque();
  estoque.adicionar('E01', 10);
  estoque.adicionar('A01', 50);
  estoque.mostrarInventario();
  print('Tem TV no estoque? ${estoque.temNoEstoque('E01')}');

  final eletronico = ProdutoEletronico(
    codigo: 'E01',
    nome: 'TV Smart 55"',
    preco: 2999.90,
    garantiaMeses: 24,
  );
  final alimento = ProdutoAlimenticio(
    codigo: 'A01',
    nome: 'Arroz Integral',
    preco: 8.50,
    dataValidade: '2023-12-31'
  );

  eletronico.gerarEtiquetaEnvio();

  final carrinho = CarrinhoDeCompras();
  carrinho.adicionarProduto(eletronico);
  carrinho.adicionarProduto(alimento);

  await salvarCarrinho('carrinho.json', carrinho);
  final carregado = await carregarCarrinho('carrinho.json');
  carregado.exibirCarrinho();
}
