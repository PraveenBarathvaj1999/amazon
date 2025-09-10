import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NewTab extends StatefulWidget {
  const NewTab({super.key});

  @override
  State<NewTab> createState() => _NewTabState();
}

class _NewTabState extends State<NewTab> {
  String? email;
  String? password;
 String? emailsecure;
  String? passwordsecure;
  SharedPreferences? _sharedPreferences;
  FlutterSecureStorage? _storage;
    String? emailhive;
     String? passwordhive;
  final userbox = Hive.box("userInfoBox");

  @override
  void initState() {
    getHiveData();
    // getLoginValues();
    // getLoginSecuredValues();
    super.initState();
}
  // @override
  // void initState() {
  //   // getLoginValues();
  //   getLoginSecuredValues();
  //   super.initState();
  // }

  // getLoginValues() async {
  //   _sharedPreferences = await SharedPreferences.getInstance();
  //   setState(() {
  //     email = _sharedPreferences!.getString("email");
  //     password = _sharedPreferences!.getString("password");
  //   });
  // }

  // getLoginSecuredValues() async {
  //   _storage = FlutterSecureStorage();
  //   String? email = await _storage!.read(key: "email");
  //   String? password = await _storage!.read(key: "password");
  //   setState(() {
  //     emailsecure = email;
  //     passwordsecure = password;
  //   });
  // }

  getHiveData() async {
    setState(() {
      emailhive = userbox.get("email");
      passwordhive = userbox.get("password");
});
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("New Tab")),

      body: Column(
        children: [
          // Text(email!),
          // Text(password!),
          // Text(emailsecure!),
          // Text(passwordsecure!),
          Text('Emailhive'),
          Text('passwordhive'),
          TextButton(
            onPressed: () async {
              await userbox.clear();
              //await _storage!.deleteAll();
              //  await _sharedPreferences!.clear();
            },
            child: Text("Loggout"),
),
        //   TextButton(
        //     onPressed: () async {
        //       await _storage!.deleteAll();
        //       //  await _sharedPreferences!.clear();
        //     },
        //     child: Text("Loggout"),
        //   ),
        ],
    ),
);
}
}


///flutter secure storage  encrypt  , stores light data 
/////hive stores huge  data 