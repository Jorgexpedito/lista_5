import 'produto.dart';
import '../mixins/rastreavel.dart'; 

class ProdutoEletronico extends Produto with Rastreavel {
  int garantiaMeses;

  ProdutoEletronico({required String codigo, required String nome, required double preco, required this.garantiaMeses})
    : super(codigo: codigo, nome: nome, preco: preco);

  @override
  String get tipo => 'Eletrônico';

  @override
  Map<String, dynamic> toJson() => {
    'tipo': tipo, 'codigo': codigo, 'nome': nome, 'preco': preco, 'garantiaMeses': garantiaMeses
  };

  factory ProdutoEletronico.fromJson(Map<String,dynamic> m) => ProdutoEletronico(
    codigo: m['codigo'], nome: m['nome'], preco: (m['preco'] as num).toDouble(), garantiaMeses: m['garantiaMeses']
  );
}
