import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:verified_resume_server/services/firestore.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // firstore
  final FirestoreService firestoreService = FirestoreService();

  // text controller
  final TextEditingController textcontroller = TextEditingController();

  //open a dialog box to add a note onpressed
  void openNoteBox({String? docID}){
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        // text user input
        content: TextField(
          controller: textcontroller,
        ),
        actions: [
          //button to save
          ElevatedButton(
            onPressed: (){
              // add a new note
              if (docID == null) {
                firestoreService.addNote(textcontroller.text);
              }

              // update existing note
              else {
                firestoreService.updateNote(docID, textcontroller.text);
              }

              // clear text controller
              textcontroller.clear();

              // close the box
              Navigator.pop(context);

            }, 
            child: const Text("add"))
        ],
      ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notes")),
      floatingActionButton: FloatingActionButton(
        onPressed: openNoteBox,
        child: const Icon(Icons.add),
        
        ),
        body: StreamBuilder<QuerySnapshot>(
          stream: firestoreService.getNoteStream(),
          builder: (context, snapshot) {
            // if we have data, get all the docs
            if (snapshot.hasData) {
              List notesList = snapshot.data!.docs;

              // display as a list
              return ListView.builder(
                itemCount: notesList.length,
                itemBuilder: (context, index) {
                  // get individual doc
                  DocumentSnapshot document = notesList[index]; 
                  String docID = document.id;

                  // get note from each doc
                  Map<String, dynamic> data = 
                    document.data() as Map<String, dynamic>;
                  String noteText = data['note'];

                  // display as list tile
                  return ListTile(
                    title: Text(noteText),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        //update note
                        IconButton(
                          onPressed: () => openNoteBox(docID: docID),
                          icon: const Icon(Icons.settings),
                        ),
                        // delete note
                        IconButton(
                          onPressed: () => firestoreService.deleteNote(docID),
                          icon: const Icon(Icons.delete),
                        ),
                      ],
                    )
                  );

                },
              );
            }
            // if there is no data
            else {
              return const Text("No notes..");
            }
          },
        ),
    );
  }
}