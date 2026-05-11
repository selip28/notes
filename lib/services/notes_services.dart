import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:notes/model/note.dart';

class NotesServices {
  static final CollectionReference notesCollection =
      FirebaseFirestore.instance.collection('notes');

  static Future<void> updateNotes(Note note) async {
    await notesCollection.doc(note.id).set({
      'title': note.title,
      'content': note.content,
      'time': DateTime.now().toString(),
    });
  }

  static Future<List<Note>> getNotes() async {
    QuerySnapshot snapshot = await notesCollection
        .orderBy('time', descending: true)
        .get();

    List<Note> notes = [];

    for (var document in snapshot.docs) {
      final data =
          document.data() as Map<String, dynamic>;

      notes.add(
        Note(
          id: document.id,
          title: data['title'],
          content: data['content'],
          time: data['time'],
        ),
      );
    }

    return notes;
  }

  static Future<void> deleteNote(String id) async {
    await notesCollection.doc(id).delete();
  }
}