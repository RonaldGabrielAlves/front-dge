import 'package:flutter/foundation.dart';

class NoteAddItem {
  String? name;
  String? other;
  int? qtd;
  int? id_user;
  String? image;


  NoteAddItem({
    @required this.name,
    @required this.other,
    @required this.qtd,
    @required this.id_user,
    @required this.image
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "other": other,
      "qtd": qtd,
      "id_user": id_user,
      "image": image
    };
  }
}
