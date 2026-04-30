import 'package:hive/hive.dart';
import '../models/note_model.dart';

class HiveService {
  static const String boxName = "notesBox";

  static Box<NoteModel> getBox() {
    return Hive.box<NoteModel>(boxName);
  }

  static Future<void> addNote(String text) async {
    final box = getBox();
    await box.add(NoteModel(text: text));
  }

  static List<NoteModel> getNotes() {
    final box = getBox();
    return box.values.toList();
  }

  static Future<void> deleteNote(int index) async {
    final box = getBox();
    await box.deleteAt(index);
  }

  static Future<void> updateNote(int index, String newText) async {
    final box = getBox();
    await box.putAt(index, NoteModel(text: newText));
  }
}
