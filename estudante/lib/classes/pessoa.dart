class Pessoa {
  String nome;

  Pessoa(this.nome);

  void sudacao() {
    print("Olá, meu nome é $nome");

    print("meu hash eh $hashCode");
  }

  String getSaudacao() => "Olá, meu nome é $nome";

  String getHash() => "meu hash eh $hashCode";

}
