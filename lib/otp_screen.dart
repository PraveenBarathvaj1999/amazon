import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:learning/newtab.dart';

class OtpScreen extends StatefulWidget {
  final String verificationid;
  final String phonenumber;
  const OtpScreen({
    super.key,
    required this.verificationid,
    required this.phonenumber,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  TextEditingController _otpController = TextEditingController();
  FirebaseAuth auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("OTP Screen")),

      body: Column(
        children: [
          Text("OTP Sent to this Number ${widget.phonenumber}"),
          TextFormField(controller: _otpController),
          TextButton(
            onPressed: () async {
              try {
                PhoneAuthCredential phoneAuthCredential =
                    PhoneAuthProvider.credential(
                      verificationId: widget.verificationid,
                      smsCode: _otpController.text,
                    );
                await auth.signInWithCredential(phoneAuthCredential);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Otp Verified Successfully")),
                );
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return NewTab();
                    },
                  ),
                );
              } on FirebaseAuthException catch (e) {
                if (e.code == "invalid-verification-code") {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("The Provided OTP is Invalid")),
                  );
                }
              } catch (e) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(e.toString())));
              }
            },
            child: Text("Verify OTP"),
          ),
        ],
      ),
    );
  }
}