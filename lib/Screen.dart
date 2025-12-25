import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tictactoe/Game.dart';

class Screen extends StatefulWidget {
  const Screen({super.key});

  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {

  String? player1;
  String? player2;

  LinearGradient  linear = LinearGradient(
      colors: [
        Color(0xff4d05e2),
        Color(0xff1b0f4c)],
      stops: [0.0,1.0],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: linear
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Enter Player Name',
                    style: GoogleFonts.dancingScript(
                      textStyle: TextStyle(
                        color: Color(0xFFE6C621),
                        fontWeight: FontWeight.w900,
                        fontSize: 35
                      )
                    ),
                  ),
                  SizedBox(height: 30,),
                  headingText(name: 'Player 1'),
                  SizedBox(height: 20,),
                  TextField(
                    onChanged: (value) {
                      setState(() {
                        player1 = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Enter Name',
                      filled: true,
                      fillColor: Colors.white,
                      focusColor: Color(0xFFE5B586),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFFE5B586),
                          width: 4.0,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      hintStyle: TextStyle(
                        color: Colors.black45,
                      ),
                      border: OutlineInputBorder(),
                    ),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30,),
                  headingText(name: 'Player 2'),
                  SizedBox(height: 20,),
                  TextField(
                    onChanged: (value) {
                      setState(() {
                        player2 = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Enter Name',
                      filled: true,
                      fillColor: Colors.white,
                      focusColor: Color(0xFFE5B586),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFFE5B586),
                          width: 4.0,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      hintStyle: TextStyle(
                        color: Colors.black45,
                      ),
                      border: OutlineInputBorder(),
                    ),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30,),
                  Container(
                    width: double.infinity,
                    height: 65,
                    child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => Game(
                            player1: player1!,
                            player2: player2!,
                          )));
                        },
                    child: Text(
                      'Start Game',
                      style: GoogleFonts.leckerliOne(
                        textStyle: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                        )
                      ),
                    ),
                      style: ElevatedButton.styleFrom(
                        elevation: 5.0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(50)),
                        backgroundColor: Color(0xffe1be12),
                        foregroundColor: Color(0xFF2F1B68)
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class headingText extends StatelessWidget {
  const headingText({required this.name});

  final String name;
  @override
  Widget build(BuildContext context) {
    return Text(
      name,
      style: GoogleFonts.signikaNegative(
        textStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 25
        ),
      ),
    );
  }
}
