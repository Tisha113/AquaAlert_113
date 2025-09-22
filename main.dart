import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'pages/welcome_page.dart';
import 'pages/login_page.dart';




void main()async{
  await Supabase.initialize(url: "https://wiitawfnytoupcpveyrb.supabase.co", anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndpaXRhd2ZueXRvdXBjcHZleXJiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTYxODY2NTgsImV4cCI6MjA3MTc2MjY1OH0.w7j4TE4TGMpPvQemRmMyf9BJPBg6RuxXseWrWHib9Uw");
  runApp(Myapp());
}
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: WelcomePage(),
    );
  }
}