class Produto {
  String? nome;
  double? preco;

  // contrutor com parâmetros nomeados (Named Parameters)
  Produto({this.nome, this.preco});

  String exibirProduto() =>
      "Produto: $nome, Preço: R\$ ${preco!.toStringAsFixed(2)}";

  String getProduto() {
    return "Produto: $nome, Preço: R\$ ${preco!.toStringAsFixed(2)}";
  }
}
