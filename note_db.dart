import 'package:supabase_flutter/supabase_flutter.dart';
class NoteDatabase{
  final notesTable = Supabase.instance.client.from("notes");
  //create/insert
  Future<void>createNote(String content)async{
    await notesTable.insert(
        {
          'content':content,
        }
    );
  }
  //update
  Future<void>updateNote(dynamic noteId,String content)async{
    await notesTable.update(
        {
          'content':content}
    ).eq('id',noteId);
  }
  //Delete
Future<void>deleteNote(dynamic noteId)async{
    await notesTable.delete().eq('id',noteId);
}

}