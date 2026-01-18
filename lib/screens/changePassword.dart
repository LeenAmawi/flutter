import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled3/screens/welcome.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final currentPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
          Container(decoration:  BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/signup.jpg'),
                fit: BoxFit.cover,
              ),
            ),),

          Form(key: _formKey,
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
              children: [SizedBox(height: 50),

                Text('Change Password',
                  style: GoogleFonts.dancingScript(
                    fontSize: 45, color: Colors.lime[900],
                  ),),

                SizedBox(height: 40),

                /////////////////current password///////////////////////////////
                _inputDecoration(
                  label: 'Current Password',
                  controller: currentPassword,
                  isPassword: true,
                ),

               SizedBox(height: 15),
                /////////////////New password//////////////////////////////////////
                _inputDecoration(
                  label: 'New Password',
                  controller: newPassword,
                  isPassword: true,
                ),
                SizedBox(height: 15),

                /////////////////Confirm password//////////////////////////////////////
                _inputDecoration(
                  label: 'Confirm New Password',
                  controller: confirmPassword,
                  isPassword: true,
                ),

                SizedBox(height: 35),

                SizedBox(
                  width: 220, height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => WelcomePage(),),
                              (route) => false,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lime[900],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: Text('Update',
                      style: GoogleFonts.dancingScript(
                        fontSize: 26,
                        color: Color.fromRGBO(252, 253, 253, 1),
                        fontWeight: FontWeight.bold,
                      ),),
                  ),),

                SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _inputDecoration({
    required String label,
    required TextEditingController controller,
    bool isPassword = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(left: 55, right: 30, top: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Padding(
            padding: EdgeInsets.only(left: 30, bottom: 6),
            child: Text(label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.lime[900],
              ),
            ),
          ),
          SizedBox(
            width: 300, height: 50,
            child: TextFormField(
              controller: controller,
              obscureText: isPassword,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return '$label cannot be empty';
                }
                if (label == 'Confirm New Password' &&
                    value != newPassword.text) {
                  return 'Passwords do not match';
                }
                if (label == 'New Password' && value.length < 5) {
                  return 'Password must be at least 5 chars';
                }
                return null;
              },
              style: GoogleFonts.cactusClassicalSerif(
                fontSize: 12,
                color:Color.fromRGBO(0, 0, 0, 1),
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: Color.fromARGB(255, 252, 253, 251),
                contentPadding:
                 EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: Colors.lime[900]!,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: Colors.lime[900]!,
                    width: 2,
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