import 'package:classwork/auth/auth_gate.dart';
import 'package:classwork/pages/login_page.dart';
import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;
    return  Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("Images/waterr.jpeg",fit:BoxFit.fill),
          ),
          Center(
              child: Column(
                children: [
                  SizedBox(height: height * 0.35,),
                  Text("Aqua Alert",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                        color: Colors.black
                    ) ,),
                  SizedBox(height: height * 0.015,),
                  Text("welcome to my page"),
                  SizedBox(height: height* 0.3,),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.black,
                          minimumSize: Size(200, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          )
                      ),

                      onPressed:(){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context)=>AuthGate())
                        );
                      },child: Text("let's go"))
                ],
              )
          ),

        ],
      ),
    );
  }
}
