import 'dart:convert';
import 'dart:typed_data';

import 'package:estacio_dge/views/add_item_page.dart';
import 'package:estacio_dge/widget/bottom_sheet_item.dart';
import 'package:flutter/material.dart';
import 'package:estacio_dge/services/item_services.dart';
import '../main.dart';
import '../models/notes_item.dart';

class ListViewItens extends StatefulWidget {
  @override
  State<ListViewItens> createState() => _ListViewItensState();
}

class _ListViewItensState extends State<ListViewItens> {
  final ItemService _itemLostService = getIt<ItemService>();

  List<NotesItem> _items = [];
  List<bool> _expanded = [];
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchItems();
  }

  void _fetchItems() async {
    final response = await _itemLostService.getNotesList();
    if (response.error == false && response.data != null) {
      setState(() {
        _items = response.data!;
        _expanded = List<bool>.filled(_items.length, false);
      });
    } else {
      setState(() {
        _errorMessage = response.errorMessage ?? 'Erro desconhecido';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_errorMessage != null) {
      return Center(
        child: Text(
          _errorMessage!,
          style: TextStyle(color: Colors.red, fontSize: 16),
        ),
      );
    }

    return _items.isEmpty
        ? Center(child: CircularProgressIndicator())
        : ListView.builder(
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return Dismissible(
          key: Key(item.id.toString()),
          direction: DismissDirection.horizontal,

          confirmDismiss: (direction) async {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddItemPage(
                  userId: item.id_user!,
                  itemToEdit: item,
                ),
              ),
            );
            _fetchItems();
            //setState(() {});
            return false;
          },

          child: Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            if (item.image.isNotEmpty) _buildImage(item.image),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Tooltip(
                                    message: item.name1,
                                    child: Text(
                                      "${item.name1}",
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                  Tooltip(
                                    message: "Quantidade: ${item.qtd}",
                                    child: Text(
                                      "Quantidade: ${item.qtd}",
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                  Tooltip(
                                    message: item.other,
                                    child: Text(
                                      "Outro: ${item.other}",
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          _expanded[index]
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                        ),
                        onPressed: () {
                          setState(() {
                            _expanded[index] = !_expanded[index];
                          });
                        },
                      ),
                    ],
                  ),
                  if (_expanded[index]) ...[
                    const SizedBox(height: 8),

                    const SizedBox(height: 8),
                    Text("Usuário: ${item.name}"),
                  ]
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildImage(String base64Image) {
    final base64Data = base64Image.contains(",")
        ? base64Image.split(",")[1]
        : base64Image;

    Uint8List imageBytes = base64Decode(base64Data);

    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: Image.memory(
        imageBytes,
        width: MediaQuery.of(context).size.width * 0.2,
        height: MediaQuery.of(context).size.width * 0.2,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildInfoRow(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Icon(Icons.check, color: Colors.green, size: 20),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}