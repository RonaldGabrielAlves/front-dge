class NotesItemid {
  int id;
  String name;
  String name1;
  String other;
  int qtd;
  int id_user;
  String image;

  NotesItemid(
      {required this.id,
        required this.name,
        required this.name1,
        required this.other,
        required this.qtd,
        required this.id_user,
        required this.image});

  factory NotesItemid.fromJson(Map<String, dynamic> item) {
    return NotesItemid(
        id: item['id'],
        name: item['name'],
        name1: item['name1'],
        other: item['other'],
        qtd: item['qtd'],
        id_user: item['id_user'],
        image: item['image']);
  }
}
