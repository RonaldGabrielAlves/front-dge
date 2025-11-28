import 'dart:convert';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:estacio_dge/main.dart';
import 'package:estacio_dge/models/notes_item.dart';
import 'package:estacio_dge/widget/input_label_widget.dart';
import 'package:estacio_dge/widget/submit_button_widget.dart';

import '../models/notes_add_item.dart';
import '../models/notes_update_item.dart';
import '../models/notes_users.dart';
import '../services/item_services.dart';
import '../views/home_page.dart';

class BottomSheetItem extends StatefulWidget {
  final double screenHeight;
  final int userId;
  final NotesItem? itemToEdit;

  const BottomSheetItem({
    Key? key,
    required this.screenHeight,
    required this.userId,
    this.itemToEdit
  }) : super(key: key);

  @override
  State<BottomSheetItem> createState() => _BottomSheetItemState();
}

class _BottomSheetItemState extends State<BottomSheetItem> {
  late int userId;

  @override
  void initState() {
    super.initState();

    userId = widget.userId;

    if (widget.itemToEdit != null) {
      nameController.text = widget.itemToEdit!.name1;
      otherController.text = widget.itemToEdit!.other;
      qtdController.text = widget.itemToEdit!.qtd.toString();
      imageController.text = widget.itemToEdit!.image;
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
  //ItemLostService get service => GetIt.I<ItemLostService>();
  final service = GetIt.I.call<ItemService>();

  String? errorMessage;
  NotesItem? note;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController otherController = TextEditingController();
  //int? id = userId;
  final TextEditingController qtdController = TextEditingController();
  final TextEditingController imageController = TextEditingController();


  int selectedType = -1;

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.screenHeight * 1,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 25, left: 45, right: 45, bottom: 10),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20,),
                InputLabelWidget(type: 3, controller: nameController, maxLength: 45, minLength: 1, placeholder: "name...", label: "Nome"),
                InputLabelWidget(type: 3, controller: qtdController, maxLength: 10000, minLength: 1, placeholder: "quantidade", label: "Quantidade", keyboardType: TextInputType.number,),
                InputLabelWidget(type: 3, controller: otherController, maxLength: 100, minLength: 1, placeholder: "outro", label: "outro"),
                GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    height: 150,
                    width: 150,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: imageController.text.isNotEmpty
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.memory(
                        base64Decode(imageController.text.split(',')[1]),
                        fit: BoxFit.cover,
                      ),
                    )
                        : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.camera_alt,
                              size: 40, color: Colors.grey),
                          SizedBox(height: 10),
                          Text("Adicionar Imagem",
                              style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                SubmitButtonWidget(
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {

                      if (widget.itemToEdit == null) {
                        // -------- CADASTRAR --------
                        final note = NoteAddItem(
                          name: nameController.text,
                          qtd: int.tryParse(qtdController.text),
                          other: otherController.text,
                          id_user: widget.userId,
                          image: imageController.text,
                        );

                        final result = await service.createNote(note);
                        _showSnack(result.error! ? "Erro ao cadastrar" : "Item cadastrado!");
                      } else {
                        final note = NoteUpdtItem(
                          id: widget.itemToEdit!.id,
                          name: nameController.text,
                          qtd: int.tryParse(qtdController.text),
                          other: otherController.text,
                          id_user: widget.userId,
                          image: imageController.text,
                        );

                        final result = await service.updateNote(note);
                        _showSnack(result.error! ? "Erro ao atualizar" : "Item atualizado!");
                      }

                      Navigator.pop(context); // volta para a lista
                    }
                  },
                  placeholder: "SALVAR",
                ),
                SizedBox(height: 20,),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final bytes = await File(pickedFile.path).readAsBytes();
      final base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";

      setState(() {
        imageController.text = base64Image;
      });
    }
  }
  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }
}

