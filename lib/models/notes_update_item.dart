import 'package:flutter/foundation.dart';

class NoteUpdtItem {
  int? id;
  String? name;
  String? other;
  int? qtd;
  int? id_user;
  String? image;

  NoteUpdtItem({
    @required this.id,
    @required this.name,
    @required this.other,
    @required this.qtd,
    @required this.id_user,
    @required this.image
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "other": other,
      "qtd": qtd,
      "id_user": id_user,
      "image": image
    };
  }
}