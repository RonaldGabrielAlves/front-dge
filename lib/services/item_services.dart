import 'dart:convert';
import 'package:estacio_dge/models/api_response.dart';
import 'package:estacio_dge/models/notes_add_item.dart';
import 'package:estacio_dge/models/notes_item.dart';
import 'package:estacio_dge/models/notes_update_item.dart';
import 'package:http/http.dart' as http;
import 'package:estacio_dge/models/notes_itemid.dart';

class ItemService {
  static const API = 'http://192.168.1.8:5000';

  Future<APIResponse<List<NotesItem>>> getNotesList() {
    return http.get(Uri.parse(API + '/api/Item')).then((data) {
      print('Resposta da API (status): ${data.statusCode}');
      print('Resposta da API (body): ${data.body}');
      if (data.statusCode == 200) {
        try {
          final jsonData = json.decode(data.body);
          if (jsonData is List) {
            final notes = jsonData
                .map((item) => NotesItem.fromJson(item))
                .toList();
            return APIResponse<List<NotesItem>>(data: notes);
          } else {
            return APIResponse<List<NotesItem>>(
                error: true, errorMessage: 'Formato de dados inválido');
          }
        } catch (e) {
          print('Erro ao decodificar JSON: $e');
          return APIResponse<List<NotesItem>>(
              error: true, errorMessage: 'Erro ao processar dados da API');
        }
      }
      return APIResponse<List<NotesItem>>(
          error: true, errorMessage: 'Erro HTTP: ${data.statusCode}');
    }).catchError((error) {
      print('Erro ao conectar à API: $error');
      return APIResponse<List<NotesItem>>(
          error: true, errorMessage: 'Erro de conexão com a API');
    });
  }

  Future<APIResponse<NotesItemid>> getNote(int id) {
    return http
        .get(Uri.parse(API + '/api/Item/' + id.toString()))
        .then((data) {
      if (data.statusCode == 200) {
        final jsonData = json.decode(data.body);
        return APIResponse<NotesItemid>(
            data: NotesItemid.fromJson(jsonData));
      }
      return APIResponse<NotesItemid>(
          error: true, errorMessage: 'Ocorreu um erro!');
    }).catchError((_) => APIResponse<NotesItemid>(
            error: true, errorMessage: 'Ocorreu um erro!'));
  }

  Future<APIResponse<bool>> createNote(NoteAddItem item) {
    return http
        .post(Uri.parse(API + '/api/Item'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode(item.toJson()))
        .then((data) {
      if (data.statusCode == 200) {
        return APIResponse<bool>(data: true);
      }
      //print('HTTP status code: ${data.statusCode}');
      //print('HTTP response body: ${data.body}');
      return APIResponse<bool>(error: true, errorMessage: 'Ocorreu um erro!');
    }).catchError((error) {
      //print('Error: $error');
      return APIResponse<bool>(error: true, errorMessage: 'Ocorreu um erro!');
    });
  }

  Future<APIResponse<bool>> updateNote(NoteUpdtItem item) {
    return http
        .put(Uri.parse(API + '/api/Item'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode(item.toJson()))
        .then((data) {
      if (data.statusCode == 200) {
        return APIResponse<bool>(data: true);
      }
      //print('HTTP status code: ${data.statusCode}');
      //print('HTTP response body: ${data.body}');
      return APIResponse<bool>(error: true, errorMessage: 'Ocorreu um erro!');
    }).catchError((error) {
      //print('Error: $error');
      return APIResponse<bool>(error: true, errorMessage: 'Ocorreu um erro!');
    });
  }

  Future<APIResponse<bool>> deleteNote(String id) {
    return http.delete(Uri.parse(API + '/api/Item/' + id.toString()),
        headers: {'Content-Type': 'application/json'}).then((data) {
      if (data.statusCode == 200) {
        return APIResponse<bool>(data: true);
      }
      //print('HTTP status code: ${data.statusCode}');
      //print('HTTP response body: ${data.body}');
      return APIResponse<bool>(
          error: true,
          errorMessage: 'O item não pode ser deletado, ele possui alugueis!');
    }).catchError((error) {
      //print('Error: $error');
      return APIResponse<bool>(
          error: true,
          errorMessage: 'O item não pode ser deletado, ele possui alugueis!');
    });
  }
}
