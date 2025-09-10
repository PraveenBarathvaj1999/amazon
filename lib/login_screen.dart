import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:learning/sliderscreen.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'newtab.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<LoginScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  String selectedDropDown = "Male";
  bool isvisible = false;
  bool ischeckList = false;
  bool ischeckbox = false;
  bool? ischecktri;
  bool changevalue = false;
  double? latitude;
  double? longitude;
  String? currentaddress;

  PackageInfo _packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );
  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  @override
  void initState() {
    super.initState();
    checklocationserviceenabled();
    _initPackageInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: changevalue ? Colors.black : Colors.white,
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 100.0,
        // backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 10.0,
        shadowColor: Colors.lightGreen,
        // leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
        // leadingWidth: 150.0,
        title: Text("Login Screen"),
        actions: [
          PopupMenuButton(
            onSelected: (value) {
              switch (value) {
                case "newtab":
                  Navigator.pushReplacementNamed(context, "/newtab");
                  break;
                case "newWindow":
                  Navigator.pushReplacementNamed(context, "/editscreen");
                  break;
                case "userlist":
                  Navigator.pushReplacementNamed(context, "/userlist");
                  break;
                case "signup":
                  Navigator.pushReplacementNamed(context, "/signuppage");
                  break;
              }
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem(value: "newtab", child: Text("New Tab")),
                PopupMenuItem(value: "newWindow", child: Text("New Window")),
                PopupMenuItem(value: "userlist", child: Text("User Details")),
                PopupMenuItem(value: "signup", child: Text("Signup")),
              ];
            },
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.brown,
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.0),
                color: Colors.blue,
              ),
              child: UserAccountsDrawerHeader(
                accountName: Text('Praveen'),
                accountEmail: Text('praveen@1999'),
                currentAccountPicture: CircleAvatar(child: Text("P")),
                currentAccountPictureSize: Size.square(30.0),
              ),
            ),
            ListTile(title: Text('Exit'), onTap: () {}),
            ListTile(
              trailing: IconButton(
                onPressed: () {
                  showAlertDialog();
                },
                icon: Icon(Icons.exit_to_app),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          child: Column(
            children: [
              // Image.asset('lib/images/bird.jpg'),
              ClipOval(child: Image.asset('lib/images/bird.jpg')),
              Image.network(
                'https://akm-img-a-in.tosshub.com/indiatoday/images/story/202201/Rajinikanth_Aishwarya_Dhanush__1200x768.jpeg?size=690:388',
              ),
              TextFormField(
                controller: emailcontroller,
                validator: (value) {
                  if (value == "" || value == null || value.isEmpty) {
                    return "Please Enter the Values";
                  }
                  return null;
                },
              ),
              Stack(
                children: [
                  TextFormField(
                    controller: passwordcontroller,
                    obscureText: isvisible,
                    validator: (value) {
                      if (value == "" || value == null || value.isEmpty) {
                        return "Please Enter the Values";
                      }
                      return null;
                    },
                  ),

                  Positioned(
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          isvisible = !isvisible;
                        });
                      },
                      icon: isvisible
                          ? Icon(Icons.visibility)
                          : Icon(Icons.visibility_off_outlined),
                    ),
                  ),
                ],
              ),

              TextButton(
                onPressed: () {
                  if (formkey.currentState!.validate()) {
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Please Enter the Valid Credentials"),
                      ),
                    );
                    Fluttertoast.showToast(
                      timeInSecForIosWeb: 8,
                      gravity: ToastGravity.SNACKBAR,
                      backgroundColor: Colors.amber,
                      webPosition: 'right',
                      msg: "Please enter the valid credentials",
                    );
                  }
                },
                child: Text("Login"),
              ),
              Text(_packageInfo.version),
              Text(_packageInfo.buildNumber),

              Checkbox(
                value: ischeckbox,
                onChanged: (bool? newValues) {
                  setState(() {
                    ischeckbox = newValues!;
                  });
                },
              ),
              CheckboxListTile(
                title: Text("Remember Me"),
                controlAffinity: ListTileControlAffinity.leading,
                value: ischeckList,
                onChanged: (bool? newValue) {
                  setState(() {
                    ischeckList = newValue!;
                  });
                },
              ),
              Checkbox(
                tristate: true,
                value: ischecktri,
                onChanged: (newValue) {
                  setState(() {
                    ischecktri = newValue!;
                  });
                },
              ),
              TextButton(
                onPressed: () {
                  requestLocationPermission();
                },
                child: Text("Login"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SliderScreen();
                      },
                    ),
                  );
                },
                child: Text("Login"),
              ),
              IconButton(onPressed: () {}, icon: Icon(Icons.abc)),
              BackButton(onPressed: () {}),
              CloseButton(onPressed: () {}),
              FloatingActionButton(
                tooltip: "Add",
                onPressed: () {},
                child: Icon(Icons.add),
              ),
              GestureDetector(child: Text("Login"), onTap: () {}),
              GestureDetector(child: Icon(Icons.abc), onTap: () {}),
              InkWell(onTap: () {}, child: Text("Login")),
              OutlinedButton(onPressed: () {}, child: Text('Login')),
              Switch(
                value: changevalue,
                onChanged: (bool newvalue) {
                  setState(() {
                    changevalue = newvalue;
                  });
                },
              ),
              DropdownButton(
                value: selectedDropDown,
                items: ["Male", "Female"].map((String value) {
                  return DropdownMenuItem(child: Text(value), value: value);
                }).toList(),
                onChanged: (newvalue) {
                  setState(() {
                    selectedDropDown = newvalue!;
                  });
                },
              ),
              DropdownButtonFormField(
                decoration: InputDecoration(border: OutlineInputBorder()),
                value: selectedDropDown,
                items: ["Male", "Female"].map((String value) {
                  return DropdownMenuItem(child: Text(value), value: value);
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    selectedDropDown = newValue!;
                  });
                },
                validator: (value) {
                  if (value == "" || value == null || value.isEmpty) {
                    return "Please Select the DropDown";
                  }
                  return null;
                },

                // DropdownButtonFormField(
                //   decoration: InputDecoration(border: OutlineInputBorder()),
                //   value: selectedDropDown,
                //   items: ["male","female"].
                //   onChanged: (){})
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          switch (value) {
            case 0:
              break;
            case 1:
              break;
          }
        },
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_checkout),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_checkout),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_checkout),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_checkout),
            label: "Cart",
          ),
        ],
      ),
    );
  }

  showAlertDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Text("Exit to App"),
          content: Text("Are you want to Exit the app!!!"),
          actions: [
            TextButton(onPressed: () {}, child: Text("yes")),
            TextButton(onPressed: () {}, child: Text("No")),
          ],
        );
      },
    );
  }

  BottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          height: 200.0,
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text("Choose an Option:"),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: () {}, child: Text("Camera")),
                  ElevatedButton(onPressed: () {}, child: Text("Gallery")),
                  ElevatedButton(onPressed: () {}, child: Text("Files")),
                ],
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: CloseButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> saveLoginValues() async {
    SharedPreferences _shredPreferences = await SharedPreferences.getInstance();
    await _shredPreferences.setString("email", emailcontroller.text);
    await _shredPreferences.setString("password", passwordcontroller.text);
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return NewTab();
        },
      ),
    );

    saveLoginSecuredValues() async {
      FlutterSecureStorage _storage = FlutterSecureStorage();
      await _storage.write(key: "email", value: emailcontroller.text);
      await _storage.write(key: "password", value: passwordcontroller.text);

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return NewTab();
          },
        ),
      );
    }
  }

  Future<void> saveHiveData() async {
    final usebox = Hive.box("userInfoBox");
    await usebox.put("email", emailcontroller.text);
    await usebox.put("password", passwordcontroller.text);
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return NewTab();
        },
      ),
    );
  }

  Future<void> checklocationserviceenabled() async {
    bool islocatedserviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!islocatedserviceEnabled) {
      showLocationServiceDisabledDialog();
    }
    await requestLocationPermission();
  }

  void showLocationServiceDisabledDialog() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Location service disabled'),
          content: Text('please enable location to use the app features'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('open settings'),
            ),
          ],
        );
      },
    );
  }

  Future<void> requestLocationPermission() async {
    final locationStatus = await Permission.location.request();

    if (locationStatus.isGranted) {
      getCurrentLocation();
    } else if (locationStatus.isDenied) {
      bool isrequestagain = await showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Permission Required"),
            content: Text(
              "This app needs location permission to use this function",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
                child: Text("Cancel"),
              ),

              TextButton(
                onPressed: () async {
                  Navigator.of(context).pop(true);
                },
                child: Text("Retry"),
              ),
            ],
          );
        },
      );
      if (isrequestagain) {
        final locationnewStatus = await Permission.location.request();
        if (locationnewStatus.isGranted) {
          getCurrentLocation();
        }
      }
    } else if (locationStatus.isPermanentlyDenied) {
      await Geolocator.openAppSettings();
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      List<Placemark> placemark = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      Placemark place = placemark.first;
      setState(() {
        latitude = position.latitude;
        longitude = position.longitude;
        currentaddress =
            "${place.street}, ${place.locality}, ${place.postalCode},${place.country}";
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
  //expanded, flexible , flex , wrap ,divider , vertical divider , listview  and types , gridview and types , sliver appbar
  //date time picker

  //what is barrier dismossable = false;
}
