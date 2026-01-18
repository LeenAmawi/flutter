import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirm = TextEditingController();

  bool loading = false;

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );
      Navigator.pop(context);
    }
    on FirebaseAuthException catch (e) {
      String msg = 'Signup failed';
      if (e.code == 'weak-password') msg = 'Password is too weak';
      if (e.code == 'email-already-in-use') msg = 'Email already in use';
      if (e.code == 'invalid-email') msg = 'Invalid email';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
    finally {
      setState(() => loading = false);
    }
  }

  void _guest() {
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/signup.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                 SizedBox(height: 60),
                 Text('Sign Up',
                 style: GoogleFonts.dancingScript(
                 fontSize: 70,
                 color: Colors.lime[900],
                    ),
                  ),
                SizedBox(height: 30),
                  _field('Email', controller: email, isEmail: true),
                  _field('Password', controller: password, isPassword: true),
                  _field('Confirm Password', controller: confirm, isPassword: true),

                 SizedBox(height: 30),

                  SizedBox(
                    width: 200,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: loading ? null : _signup,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lime[900],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: loading ?  SizedBox(
                        width: 20, height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      ) : Text('Sign Up',
                        style: GoogleFonts.dancingScript(
                          fontSize: 28,
                          color:  Color.fromRGBO(252, 253, 253, 1),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  TextButton(
                    onPressed: _guest,
                    child: Text('Continue as Guest',
                      style: GoogleFonts.cactusClassicalSerif(
                        fontSize: 11,
                        color: Colors.lime[900],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(
      String label, {
        required TextEditingController controller,
        bool isPassword = false,
        bool isEmail = false,
      })
     {
    return Padding(
      padding: EdgeInsets.only(left: 55, right: 30, top: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:  EdgeInsets.only(left: 30, bottom: 6),
            child: Text(label,
              style: TextStyle(fontSize: 14, color: Colors.lime[900]),
            ),
          ),
          SizedBox(
            width: 300,
            height: 50,
            child: TextFormField(
              controller: controller,
              obscureText: isPassword,
              keyboardType: isEmail ? TextInputType.emailAddress : TextInputType.text,
              decoration: InputDecoration(
                filled: true,
                fillColor:  Color.fromARGB(255, 252, 253, 251),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.lime[900]!, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.lime[900]!, width: 2),
                ),
              ),
              validator: (value) {
              if (value == null || value.isEmpty) return '$label cannot be empty';
              if (isEmail && !value.contains('@')) return 'Enter a valid email';
              if (label == 'Password' && value.length < 5) return 'Password must be at least 5 chars';
              if (label == 'Confirm Password' && value != password.text) return 'Passwords do not match';
              return null;
            },
            ),
          ),
        ],
      ),
    );
  }
}
