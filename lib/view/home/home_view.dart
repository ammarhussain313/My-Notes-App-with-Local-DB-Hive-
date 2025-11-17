import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:mynotesapp/boxes/box.dart';
import 'package:mynotesapp/models/notes/notes_model.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final titleController = TextEditingController();

  final descriptionController = TextEditingController();

  void deleteNote(NotesModel note) async {
    await note.delete();
  }

  Future<void> editNote(
    NotesModel note,
    String title,
    String description,
  ) async {
    titleController.text = title;
    descriptionController.text = description;
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Note"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: titleController,
                  maxLength: 24,
                  decoration: InputDecoration(
                    hint: Text("Enter title"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: descriptionController,
                  decoration: InputDecoration(
                    hint: Text("Enter description"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                note.title = titleController.text.toString();
                note.description = descriptionController.text.toString();

                await note.save();
                titleController.clear();
                descriptionController.clear();
                Navigator.pop(context);
              },
              child: Text("Edit"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Notes App"), centerTitle: true),

      body: ValueListenableBuilder<Box<NotesModel>>(
        valueListenable: Boxes.getData().listenable(),
        builder: (context, box, _) {
          final boxData = box.values.toList().cast<NotesModel>();
          return ListView.builder(
            shrinkWrap: true,
            reverse: true,
            padding: EdgeInsets.only(bottom: 12),
            itemCount: boxData.length,
            itemBuilder: (context, index) {
              return Card(
                shadowColor: Colors.white,
                color: Colors.grey.withValues(alpha: 0.01),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            boxData[index].title.toString() ?? "",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Spacer(),
                          GestureDetector(
                            onTap: () {
                              deleteNote(boxData[index]);
                            },
                            child: Icon(Icons.delete, color: Colors.red),
                          ),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {
                              editNote(
                                boxData[index],
                                boxData[index].title ?? "",
                                boxData[index].description ?? "",
                              );
                            },
                            child: Icon(
                              Icons.mode_edit_outlined,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(
                        boxData[index].description.toString() ?? "",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: InkWell(
        onTap: () {
          _addNote();
        },
        child: Container(
          height: 52,
          margin: EdgeInsets.symmetric(horizontal: 22),
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            color: Colors.blueGrey,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              "ADD NOTE",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _addNote() async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Note"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: titleController,
                  maxLength: 24,
                  decoration: InputDecoration(
                    hint: Text("Enter title"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: descriptionController,
                  decoration: InputDecoration(
                    hint: Text("Enter description"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                final data = NotesModel(
                  title: titleController.text,
                  description: descriptionController.text,
                );
                final box = Boxes.getData();
                box.add(data);
                log("---> $box");
                titleController.clear();
                descriptionController.clear();
                Navigator.pop(context);
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }
}
