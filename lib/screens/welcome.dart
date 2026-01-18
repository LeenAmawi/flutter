import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool loading = false;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
    } on FirebaseAuthException catch (e) {
      String msg = 'Login failed';

      if (e.code == 'user-not-found') msg = 'No user found for this email';
      if (e.code == 'wrong-password') msg = 'Wrong password';
      if (e.code == 'invalid-email') msg = 'Invalid email';

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
    finally {
      setState(() => loading = false);
    }
  }

  void _goSignup() {
    Navigator.pushNamed(context, '/signup');
  }

  void _forgotPassword() {
    Navigator.pushNamed(context, '/changePassword');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
            image: DecorationImage(
            image: AssetImage('assets/wel.jpg'),
             fit: BoxFit.cover,
              ),
            ),
          ),
          SingleChildScrollView(
          child: Form(
          key: _formKey, child: Padding(
           padding:  EdgeInsets.only(top: 150),
           child: Center(
            child: Column(
            children: [
            Text('Welcome',
            style: GoogleFonts.dancingScript(
           fontSize: 70,
            color: Colors.lime[900],
              ),
              ),
              SizedBox(height: 40),

             SizedBox(
             width: 300,
              height: 55,
              child: TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
               hintText: 'Email',
                filled: true,
                 fillColor:
                 Color.fromARGB(255, 252, 253, 251),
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
                       if (value == null || value.isEmpty) {
                      return 'Email cannot be empty';
                      }
                      if (!value.contains('@')) {
                     return 'Enter a valid email';
                      }
                     return null;
                     },
                    ),
                      ),

                    SizedBox(height: 12),

                      SizedBox(
                        width: 300,
                        height: 55,
                        child: TextFormField(
                      controller: passwordController,
                      obscureText: true,
                     decoration: InputDecoration(
                     hintText: 'Password',
                      filled: true,
                      fillColor:
                      Color.fromARGB(255, 252, 253, 251),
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
                            if (value == null || value.isEmpty) {
                              return 'Password cannot be empty';
                            }
                            if (value.length < 5) {
                              return 'Password must be at least 5 characters';
                            }
                            return null;
                          },
                        ),
                      ),

                      SizedBox(height: 20),

                      SizedBox(
                        width: 180,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: loading ? null : _login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lime[900],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: loading ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                              : Text('Log in',
                            style: GoogleFonts.dancingScript(
                              fontSize: 28,
                              color:  Color.fromRGBO(252, 253, 253, 1),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                       SizedBox(height: 15),

                      GestureDetector(
                        onTap: _goSignup,
                        child: Text("Don't have an account? Sign up",
                          style: GoogleFonts.cactusClassicalSerif(
                            fontSize: 12,
                            color: Colors.lime[900],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      SizedBox(height: 12),

                      GestureDetector(
                        onTap: _forgotPassword,
                        child: Text('Forgot Password?',
                          style: GoogleFonts.cactusClassicalSerif(
                            fontSize: 10,
                            color: Colors.lime[900],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
