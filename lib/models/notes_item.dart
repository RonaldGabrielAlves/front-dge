class NotesItem {
  int id;
  String name;
  String name1;
  String other;
  int qtd;
  int id_user;
  String image;

  NotesItem(
      { required this.id,
        required this.name,
        required this.name1,
        required this.other,
        required this.qtd,
        required this.id_user,
        required this.image});

  factory NotesItem.fromJson(Map<String, dynamic> item) {
    bool parseBool(dynamic value) {
      if (value is int) {
        return value == 1;
      } else if (value is bool) {
        return value;
      }
      return false;
    }

    return NotesItem(
      id: item['id'],
      name: item['name'],
      name1: item['name1'],
      other: item['other'],
      qtd: item['qtd'],
      id_user: item['id_user'],
      image: item['image'],
    );
  }

}