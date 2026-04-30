import 'package:dart_miniproject/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../services/hive_services.dart';
import '../widgets/note_title.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final TextEditingController controller = TextEditingController();

  List<NoteModel> notes = [];

  @override
  void initState() {
    super.initState();
    loadNotes();
    print("initState called");
  }

  void loadNotes() {
    notes = HiveService.getNotes();
    setState(() {});
  }

  Future<void> addNote() async {
    if (controller.text.trim().isEmpty) return;

    await HiveService.addNote(controller.text.trim());
    controller.clear();
    loadNotes();
  }

  Future<void> deleteNote(int index) async {
    await HiveService.deleteNote(index);
    loadNotes();
  }

  Future<void> editNote(int index, String oldText) async {
    TextEditingController editController = TextEditingController(text: oldText);

    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Edit Note"),
          content: TextField(
            controller: editController,
            decoration: const InputDecoration(border: OutlineInputBorder()),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (editController.text.trim().isEmpty) return;

                await HiveService.updateNote(index, editController.text.trim());

                Navigator.pop(context);
                loadNotes(); // refresh UI
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    print("dispose called");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("build called");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notes"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfileScreen()),
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // Input Field
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Enter note",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          ElevatedButton(onPressed: addNote, child: const Text("Add Note")),

          const SizedBox(height: 10),

          // List
          Expanded(
            child: notes.isEmpty
                ? const Center(child: Text("No notes available"))
                : ListView.builder(
                    itemCount: notes.length,
                    itemBuilder: (context, index) {
                      return NoteTile(
                        note: notes[index],
                        onDelete: () => deleteNote(index),
                        onEdit: () => editNote(index, notes[index].text),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
