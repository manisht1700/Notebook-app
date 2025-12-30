
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../db/NoteDatabase.dart';
import '../model/note.dart';
import 'AddEditNotePage.dart';


class NoteDetailPage extends StatefulWidget {
  final int noteId;
  const NoteDetailPage({super.key,required this.noteId});

  @override
  State<NoteDetailPage> createState() => _NoteDetailPageState();

}

class _NoteDetailPageState extends State<NoteDetailPage> {

  late Note note;

  bool isLoading = false;

  @override
  void initState() {
    refreshNote();
    super.initState();
  }
  Future refreshNote() async {
    setState(() {
      isLoading = true;
    });
    this.note = await NotesDatabase.instance.readNote(widget.noteId);
    setState(() {
      isLoading = false;
    });
  }
    @override
    Widget build(BuildContext context) => Scaffold(
      appBar:  AppBar(
        backgroundColor: Colors.green.shade200,
        title: Text("Edit Note",),titleTextStyle: TextStyle(fontSize: 25,color: Colors.black, fontWeight: FontWeight.bold),
        actions: [ editButton(),deleteButton()],
      ),
      body: isLoading?Center(child:  CircularProgressIndicator(),)
          :Padding(padding: EdgeInsets.all(12),
      child:  ListView(
        padding: EdgeInsets.symmetric(vertical: 8),
        children: [
          Text(note.title,style: TextStyle(
            color:  Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,),
          ),
      SizedBox(height: 8,),
        Text(DateFormat.yMMM().format(note.createdTime),
          style: TextStyle(color: Colors.black),
      ),
          SizedBox(height: 8,),
          Text(note.description,
          style: TextStyle(color: Colors.black, fontSize: 18),
          )
        ],
      ),
      )
    );
    Widget editButton() => IconButton(
        onPressed: () async {
      if (isLoading) return;
      await Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => AddEditNotePage(note: note,)
          )
      );
      refreshNote();
     },


     icon: Icon(Icons.edit_outlined));
     Widget deleteButton() => IconButton(
     icon : Icon(Icons.delete),
    onPressed: () async {
        await NotesDatabase.instance.delete(widget.noteId);

        Navigator.of(context).pop();
      },
    );
  }

