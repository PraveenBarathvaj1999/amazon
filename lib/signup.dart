import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:learning/classes.dart';
import 'package:learning/login_screen.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:learning/newtab.dart';
import 'package:learning/otp_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
   TextEditingController phonenumber = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  A abbh = A('praveen');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock, size: 75.0, color: Colors.blue),
              SizedBox(height: 20.0),
              Text(
                "Welcome",
                style: TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30.0),
              TextFormField(
                controller: email,
                decoration: InputDecoration(
                  hintText: "Email",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              TextFormField(
                controller: password,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Password",
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              TextFormField(
                controller: phonenumber,
                decoration: InputDecoration(
                  hintText: "Phone Number",
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    try {
                      DatabaseReference _dbref = FirebaseDatabase.instance
                          .ref()
                          .child("Users");
                      UserCredential userCredential = await auth
                          .createUserWithEmailAndPassword(
                            email: email.text,
                            password: password.text,
                          );
                          await _dbref.push().set({
                        "email": email.text,
                        "password": password.text,
                        "phone": phonenumber.text,
         });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Registered Successfully ${userCredential.user!.email}",
                          ),
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return LoginScreen();
                          },
                        ),
                      );
                    } on FirebaseAuthException catch (e) {
                      String msg = "";
                      if (e.code == "email-already-in-use") {
                        msg =
                            "The email address is already in use by another account";
                      } else if (e.code == "invalid-email") {
                        msg = "The email address is Invalid";
                      } else if (e.code == "operation-not-allowed") {
                        msg =
                            "Please Enable the firebase authentication to use these features";
                      } else if (e.code == "weak-password") {
                        msg = "Password should be atleast 6 characters";
                      }
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(msg)));
                    } catch (e) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 18.0),
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),
                  child: Text("SignUp"),
                ),
              ),
              SizedBox(height: 20.0),
              Row(
                children: [
                  Expanded(child: Divider(thickness: 1.0, color: Colors.black)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text("OR"),
                  ),
                  Expanded(child: Divider(thickness: 1.0, color: Colors.black)),
                ],
              ),
              SizedBox(height: 20.0),
              OutlinedButton.icon(
                onPressed: () async {
                  try {
                    final googleauth = await GoogleSignIn().signIn();
                    final googleuser = await googleauth!.authentication;
                    final googlesignin = await GoogleAuthProvider.credential(
                      idToken: googleuser.idToken,

                      accessToken: googleuser.accessToken,
                    );
                    UserCredential userCredential = await auth
                        .signInWithCredential(googlesignin);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Google Signin ${userCredential.user!.email}",
                        ),
                      ),
                    );
                    String? user = userCredential.user!.email;
                    if (user != null) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return NewTab();
                          },
                        ),
                      );
                    }
                  } catch (e) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                },
                icon: Icon(Icons.g_mobiledata),
                label: Text("Continue with Google"),
              ),
              OutlinedButton.icon(
                onPressed: () async {
                  try {
                    await auth.verifyPhoneNumber(
                      verificationCompleted:
                          (PhoneAuthCredential phoneAuthCredential) async {
                            await auth.signInWithCredential(
                              phoneAuthCredential,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Otp Verified Succesfully"),
                              ),
                            );
                          },
                      verificationFailed: (FirebaseAuthException e) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(e.toString())));
                      },
                      codeSent:
                          (String verificationId, int? foreceresendToken) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return OtpScreen(
                                    verificationid: verificationId,
                                    phonenumber: phonenumber.text,
                                  );
                                },
                              ),
                            );
                          },
                      codeAutoRetrievalTimeout: (String verificationId) {
                        Duration(seconds: 20);
                      },
                      phoneNumber: phonenumber.text,
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(e.toString())));
                  }
                },
                icon: Icon(Icons.phone),
                label: Text("Continue with Phone Number"),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: "Add",
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}
