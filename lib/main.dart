import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'package:learning/editscreen.dart';
import 'package:learning/signin.dart';
import 'package:learning/signup.dart';
import 'package:learning/user_page.dart';
import 'package:learning/userslist.dart';
import 'login_screen.dart';
import 'package:hive_flutter/adapters.dart';
import 'newtab.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyDtO0deG9Ii_UNEPk6OYk2Lv6QjwKQkvz0", 
      appId: "1:994316151399:android:4cbed2319bf0cee8cfc2c2", 
      messagingSenderId:  "994316151399", 
      projectId: "september1-2164e",
      databaseURL: "https://september1-2164e-default-rtdb.firebaseio.com/",
      ),
  );
  await Hive.initFlutter();
  await Hive.openBox("userInfoBox");
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

var routes = <String, WidgetBuilder>{
  "/login": (BuildContext context) => LoginScreen(),
  "/newtab": (BuildContext context) => NewTab(),
  "/userpage": (BuildContext context) => MyTabBarApp(),
  "/signuppage": (BuildContext context) => SignUpScreen(),
  "/signinpage": (BuildContext context) => SinginScreen(),
  "/editscreen": (BuildContext context) => EidtScreen(usersDatas: {}, userskeys: '',),
  "/userlist": (BuildContext context) => UserListScreen(),
};

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: routes,
      initialRoute: "/login",
      debugShowCheckedModeBanner: false,
    );
  }
}
