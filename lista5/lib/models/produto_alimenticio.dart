import 'produto.dart';

class ProdutoAlimenticio extends Produto {
  String dataValidade;
  ProdutoAlimenticio({required String codigo, required String nome, required double preco, required this.dataValidade})
    : super(codigo: codigo, nome: nome, preco: preco);

  @override
  String get tipo => 'Alimentício';

  @override
  Map<String,dynamic> toJson() => {
    'tipo': tipo, 'codigo': codigo, 'nome': nome, 'preco': preco, 'dataValidade': dataValidade
  };

  factory ProdutoAlimenticio.fromJson(Map<String,dynamic> m) => ProdutoAlimenticio(
    codigo: m['codigo'], nome: m['nome'], preco: (m['preco'] as num).toDouble(), dataValidade: m['dataValidade']
  );
}
