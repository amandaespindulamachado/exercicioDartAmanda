// 1. Criar a classe Aluno
class Aluno {
  int id;
  String nome;
  String? telefone;

  Aluno({required this.id, required this.nome, this.telefone});

  // Construtor para criar a partir do Map
  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      id: map['id'],
      nome: map['nome'],
      telefone: map['telefone'],
    );
  }
}

void main() {
  // Lista de maps que você recebeu
  List<Map<String, dynamic>> alunos = [
    {"id": 98523488, "nome": "João da Silva", "telefone": null},
    {"id": 98523489, "nome": "Lucas Evangelista", "telefone": '11996541236'},
    {"id": 98523490, "nome": "Maria Teodoro", "telefone": '11944551236'},
    {"id": 98523491, "nome": "Isabel Santos", "telefone": null},
  ];

  // 2. Converter lista de map para lista de objetos
  List<Aluno> listaAlunos = alunos.map((map) => Aluno.fromMap(map)).toList();

  // 3. Imprimir o nome de cada aluno
  for (var aluno in listaAlunos) {
    print(aluno.nome);
  }
}