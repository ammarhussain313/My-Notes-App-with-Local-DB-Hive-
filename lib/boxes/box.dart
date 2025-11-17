import 'package:hive/hive.dart';
import 'package:mynotesapp/models/notes/notes_model.dart';

class Boxes{

  static Box<NotesModel> getData() => Hive.box<NotesModel>("note");

}