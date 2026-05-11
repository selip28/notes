import 'package:flutter/material.dart';
import 'package:notes/model/note.dart';
import 'package:notes/Pages/add_notes_page.dart';
import 'package:notes/Services/notes_services.dart';

class ListNotesPage extends StatefulWidget {
  const ListNotesPage({super.key});

  @override
  State<ListNotesPage> createState() => _ListNotesPageState();
}

class _ListNotesPageState extends State<ListNotesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Notes")),

      floatingActionButton: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddNotesPage()),
          );
        },

        child: Container(
          height: 60,
          width: 60,
          decoration: const BoxDecoration(
            color: Colors.black54,
            shape: BoxShape.circle,
          ),

          child: const Center(child: Icon(Icons.add, color: Colors.white)),
        ),
      ),

      body: FutureBuilder<List<Note>>(
        key: const Key("future"),
        future: NotesServices.getNotes(),

        builder: (_, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          List<Note> notes = snapshot.data ?? [];

          return notes.isNotEmpty
              ? ListView.builder(
                  itemCount: notes.length,

                  itemBuilder: (_, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AddNotesPage(note: notes[index]),
                          ),
                        );
                      },

                      child: Container(
                        margin: EdgeInsets.only(
                          top: index == 0 ? 10 : 5,
                          bottom: index == notes.length - 1 ? 30 : 0,
                        ),

                        child: Center(
                          child: Card(
                            child: Container(
                              width: MediaQuery.of(context).size.width - 40,

                              padding: const EdgeInsets.symmetric(vertical: 5),

                              child: ListTile(
                                title: Text(notes[index].title ?? ''),

                                subtitle: Text(
                                  notes[index].content,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),

                                trailing: GestureDetector(
                                  onTap: () async {
                                    final noteId = notes[index].id;

                                    if (noteId != null) {
                                      await NotesServices.deleteNote(noteId);

                                      setState(() {});
                                    }
                                  },

                                  child: const Icon(Icons.delete),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                )
              : const Center(
                  child: Text("No Note", style: TextStyle(fontSize: 20)),
                );
        },
      ),
    );
  }
}
