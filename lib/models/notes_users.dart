class NotesClientes {
  int id;
  String? name;
  String? email;
  String? password;

  NotesClientes(
      {required this.id,
      required this.name,
      required this.email,
      required this.password});

  factory NotesClientes.fromJson(Map<String, dynamic> item) {
    return NotesClientes(
        id: item['id'],
        name: item['name'],
        email: item['email'],
        password: item['password']);
  }
}