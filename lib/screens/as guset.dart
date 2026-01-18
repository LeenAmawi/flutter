import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled3/screens/welcome.dart';

class ContinueAsGuestPage extends StatefulWidget {
  const ContinueAsGuestPage({super.key});

  @override
  State<ContinueAsGuestPage> createState() => _ContinueAsGuestPageState();
}

class _ContinueAsGuestPageState extends State<ContinueAsGuestPage> {

  void _continueAsGuest() {
    Navigator.pushAndRemoveUntil(context,
      MaterialPageRoute(builder: (_) => WelcomePage()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Stack(
        children: [Container(
            decoration:BoxDecoration(image: DecorationImage(
                image: AssetImage('assets/signup.jpg'),
                fit: BoxFit.cover,
              ),),
          ),
          Center(child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 SizedBox(height: 50),
                Text('Continue as Guest', textAlign: TextAlign.center,
                  style: GoogleFonts.dancingScript(fontSize: 55, color: Colors.lime[900],),
                ),
                SizedBox(height: 30),
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 40),
                  child: Text('You can continue using the app without creating an account.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.cactusClassicalSerif(
                      fontSize: 16, color: Colors.black87, fontWeight: FontWeight.bold,
                    ),),
                ),
                SizedBox(height: 40),
                SizedBox(width: 220, height: 45,
                  child: ElevatedButton(
                    onPressed: _continueAsGuest,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lime[900],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),),
                    child: Text('Continue',
                      style: GoogleFonts.dancingScript(
                        fontSize: 26, color: Color.fromRGBO(252, 253, 253, 1),
                        fontWeight: FontWeight.bold,
                      ),),
                  ),),
                SizedBox(height: 30),
              ],),),],
      ),);
  }
}
