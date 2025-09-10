import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class EidtScreen extends StatefulWidget {
  final Map usersDatas;
  final String userskeys;
  const EidtScreen({
    super.key,

    required this.usersDatas,
    required this.userskeys,
  });

  @override
  State<EidtScreen> createState() => _EidtScreenState();
}

class _EidtScreenState extends State<EidtScreen> {
  TextEditingController? _email;
  TextEditingController? _password;
  TextEditingController? _phone;
  DatabaseReference _dbref = FirebaseDatabase.instance.ref().child("Users");
  @override
  void initState() {
    _email = TextEditingController(text: widget.usersDatas["email"]);
    _password = TextEditingController(text: widget.usersDatas["password"]);
    _phone = TextEditingController(text: widget.usersDatas["phone"]);
    super.initState();
  }

  @override
  void dispose() {
    _email!.dispose();
    _password!.dispose();
    _phone!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Data Screen")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(controller: _email),
            TextFormField(controller: _password),
            TextFormField(controller: _phone),
            ElevatedButton(
              onPressed: () async {
                try {
                  final updateUserData = {
                    "email": _email!.text,
                    "password": _password!.text,
                    "phone": _phone!.text,
                  };
                  await _dbref.child(widget.userskeys).update(updateUserData);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Record Updated Successfully")),
                  );
                  Navigator.pop(context);
                } catch (e) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(e.toString())));
                }
              },
              child: Text("Update"),
            ),
          ],
             ),
      ),
);
}
}