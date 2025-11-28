import 'package:flutter/foundation.dart';

class NoteUpdtUsers {
  int? id;
  String? name;
  String? email;
  String? password;

  NoteUpdtUsers({
    @required this.id,
    @required this.name,
    @required this.email,
    @required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "password": password
    };
  }
}