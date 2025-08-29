import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:package_delivery/screens/bottam.dart';
import 'package:package_delivery/screens/signpage.dart';

class loginpage extends StatefulWidget {
  const loginpage({super.key});

  @override
  State<loginpage> createState() => _loginpageState();
}

class _loginpageState extends State<loginpage> {
  String? email, password;
  TextEditingController emailcontroller = new TextEditingController();
  TextEditingController paswordcontroler = new TextEditingController();

  userLogin() async {
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email!, password: password!);
    } on FirebaseAuthException catch (e) {
      if (e.code == "user-not-found") {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              "No user found for the email",
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
            )));
      } else if (e.code == "Wrong-pasword") {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              "Wrong pasword provided by user",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            )));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0XFFefeeed),
        body: Container(
            child: Column(children: [
          Image.asset("image/signin.png"),
          SizedBox(
            height: 30.0,
          ),
          Padding(
              padding: const EdgeInsets.only(left: 48.8, right: 40.8),
              child: TextField(
                  controller: emailcontroller,
                  decoration: InputDecoration(
                    hintText: "Email",
                    hintStyle: TextStyle(color: Colors.black54, fontSize: 23.0),
                  ))),
          SizedBox(
            height: 40,
          ),
          Padding(
              padding: const EdgeInsets.only(left: 48.8, right: 40.8),
              child: TextField(
                  controller: paswordcontroler,
                  decoration: InputDecoration(
                    hintText: "Pasword",
                    hintStyle: TextStyle(color: Colors.black54, fontSize: 23.0),
                  ))),
          SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 40.0),

            child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              Text(
                "Forgot Password?",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20.0,
                    fontWeight: FontWeight.w500),
              ),
            ]), // Row
          ),
          SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 30.8, right: 30.0),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Sign in",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 32.0,
                        fontWeight: FontWeight.w500),
                  ), // Text

                  GestureDetector(
                      onTap: () {
                        if (paswordcontroler.text != "" &&
                            emailcontroller.text != "") {
                          setState(() {
                            email = emailcontroller.text.trim();
                            password = paswordcontroler.text.trim();
                          });
                          userLogin();
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            backgroundColor: Colors.red,
                            content: Text(
                              "Please fill in all the details",
                              style: TextStyle(
                                  fontSize: 20.0, fontWeight: FontWeight.bold),
                            ),
                          ));
                        }
                      },
                      child: Material(
                          elevation: 5.0,
                          borderRadius: BorderRadius.circular(60),
                          child: Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                                color: Color(0xffea6d35),
                                borderRadius: BorderRadius.circular(60)),
                            child: GestureDetector(
                              onTap: (){
                                Navigator.push(context,
                                    MaterialPageRoute(builder: (context) => bottam()));
                              },
                              child: Icon(
                              Icons.arrow_forward_outlined,
                              color: Colors.white,
                              size: 36.0,
                            ),
                            ),
                          ))
                  )
                ]),
          ),
          SizedBox(
            height: 30.0,
          ), // SizedBox

          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(
              "Don't have an account?",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 16.0,
                  fontWeight: FontWeight.w500),
            ), // Text

            GestureDetector(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => signpage()));
              },
              child: Text(
                "Sign up",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold),
              ), // Text
            ),
          ])
        ])));
  }
}
