import 'package:flutter/foundation.dart';

class NoteAddUser {
  String? name;
  String? email;
  String? password;

  NoteAddUser({
    @required this.name,
    @required this.email,
    @required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "password": password
    };
  }
}
