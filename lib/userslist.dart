import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:learning/editscreen.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  DatabaseReference _dbref = FirebaseDatabase.instance.ref().child("Users");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User List Screen")),
      body: StreamBuilder(
        stream: _dbref.onValue,
        builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          } else if (!snapshot.hasData || 
              snapshot.data!.snapshot.value == null) {
            return Text("No Data Found");
          } else if (snapshot.hasError) {
            return Text("Something Went Wrong");
          }
          Map<dynamic, dynamic> users =
              snapshot.data!.snapshot.value as Map<dynamic, dynamic>;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final userskey = users.keys.elementAt(index);
              final userData = users[userskey];

              return ListTile(
                title: Column(
                  children: [
                    Text("Email :${userData["email"]}"),
                    Text("Password :${userData["password"]}"),
                    Text("Phone :${userData["phone"]}"),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return EidtScreen(
                                usersDatas: userData,
                                userskeys: userskey,
                              );
                            },
                          ),
                        );
                      },
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: () async {
                        await _dbref.child(userskey).remove();
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
              );
            },
          );
        },
    ),
);
}
}