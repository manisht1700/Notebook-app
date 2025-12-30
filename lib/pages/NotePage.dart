
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:notebook/service/auth_service.dart';
import 'package:provider/provider.dart';

import '../db/NoteDatabase.dart';
import '../model/note.dart';
import '../widget/note_card_widget.dart';
import 'AddEditNotePage.dart';
import 'NoteDetailPage.dart';
import 'login_page.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {

  late List <Note> notes;
  bool isLoading = false;

  @override
  void initState() {

    super.initState();
    refreshNotes();
    }
    @override
    void dispose() {
     NotesDatabase.instance.close();
     super.dispose();
     }

     Future refreshNotes() async{

    setState(() {
      isLoading = true;
    });
    this.notes= await NotesDatabase.instance.readAllNotes();
    setState(() {
      isLoading = false;
    });
     }


  // final authService = Provider.of<AuthService>(context);
     @override
     Widget build(BuildContext context) =>

         Scaffold(
           appBar:  AppBar(
           //  centerTitle: true,
             backgroundColor: Colors.deepPurpleAccent,
             title: const Text('Notes', style: TextStyle(fontSize: 24,color : Colors.white, fontWeight: FontWeight.bold),
             ),
             actions: [
               IconButton(
                 icon: const Icon(Icons.logout),
                 onPressed: () async {
                   final authService = Provider.of<AuthService>(context,listen: false);
                   await authService.signOut();
                   Navigator.push(context, MaterialPageRoute(builder: (context) =>
                   const LoginPage()
                   ));
                 },
               ),

               const Icon(Icons.search), SizedBox(width: 12,)
             ],
           ),
           body:  Center(
             child:  isLoading?
             CircularProgressIndicator():notes.isEmpty?
                 Text('No Notes', style: TextStyle(color:  Colors.white,fontSize: 24),
                 )
                 :buildNotes(),

            ),

           floatingActionButton: FloatingActionButton(
             foregroundColor: Colors.white,
             backgroundColor: Colors.deepPurpleAccent,
             child: Icon(Icons.add),
             onPressed: () async {
               await Navigator.of(context).push(
                   MaterialPageRoute(builder: (context) => AddEditNotePage()
                   ));
               refreshNotes();
             },
           ),
         );


  Widget buildNotes()=>StaggeredGridView.countBuilder(
    padding: EdgeInsets.all(8),
    itemCount: notes.length,
    staggeredTileBuilder:(index)=>StaggeredTile.fit(2),
    crossAxisCount: 4,
    mainAxisSpacing: 4,
    crossAxisSpacing: 4,
    itemBuilder: (context, index) {
      final note = notes[index];

      return GestureDetector(
        onTap: () async {
          await Navigator.of(context).push(
              MaterialPageRoute(builder: (context) =>
               NoteDetailPage(noteId: note.id!,),
              ));
          refreshNotes();
        },
        child:  NotesCardWidget(note: note, index: index,),
          );

        },
      );

}