import '../models/produto.dart';

mixin Rastreavel on Produto {
  void gerarEtiquetaEnvio() {
    print('=========================');
    print('ETIQUETA DE ENVIO');
    print('Código: $codigo');
    print('Produto: $nome');
    print('=========================');
  }
}
