import 'pessoa.dart';

class Estudante extends Pessoa {
  Estudante(super.nome);


  @override
  String getSaudacao() {
    return "Olá, meu nome eh $nome e sou estudante";
  }

}
