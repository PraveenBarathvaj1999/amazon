import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:learning/login_screen.dart';
import 'package:learning/signup.dart';

class SinginScreen extends StatefulWidget {
  const SinginScreen ({super.key});

  @override
  State<SinginScreen> createState() => _SinginScreenState();
}

class _SinginScreenState extends State<SinginScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_open, size: 75, color: Colors.blue),
              SizedBox(height: 20),
              Text(
                "Login",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: email,
                decoration: InputDecoration(
                  hintText: "Email",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: password,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "password",
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    try {
                      UserCredential userCredential = await auth
                          .signInWithEmailAndPassword(
                            email:email.text.trim(),
                            password: password.text.trim(),
                          );
                     ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                    content: Text("welcome back, ${userCredential.user!.email}"),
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
                      if (e.code == "email-already-in-use") { 
                      } else if (e.code == "invaild-email") {
                      } else if (e.code == "operation-not-allowed") {
                      } else if (e.code == "weak-password") {}
                    } catch (e) {
                     ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(content: Text(e.toString())),
                        );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 18),
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child:Text("Login"),
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: Divider(thickness: 1.0,color: Colors.black)),
                  Padding(padding:const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text("OR"),),
                  Expanded(child:Divider(thickness: 1.0,color: Colors.black)),
                ],
              ),
              SizedBox(height: 20),
              OutlinedButton.icon(onPressed: (){}, icon:Icon(Icons.g_mobiledata),label: Text("continue with google"),),
               TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignUpScreen()),
                  );
                },
                child: const Text("Don’t have an account? Signup"),
              ),
            ],
          ),
        ),
    ),
);
}
}