import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:package_delivery/screens/add%20package.dart';
import 'package:package_delivery/screens/bottam.dart';
import 'package:package_delivery/screens/home.dart';
import 'package:package_delivery/screens/loginpage.dart';
import 'package:package_delivery/screens/order.dart';
import 'package:package_delivery/screens/signpage.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  final FirebaseOptions options = FirebaseOptions(
    apiKey: "AIzaSyBIO0OE5pJtL50IuSKkY-CeImPjMZCsUGQ",
    appId: "1:976784121611:android:dd3381fe7e1df57c190c0e",
    messagingSenderId: "976784121611",
    projectId: "packagedeliveryapp1",

  );

  if (options != null) {
    await Firebase.initializeApp(options: options);
  } else {
    throw Exception("FirebaseOptions cannot be null when creating the default app.");
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'package_delivery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: false,
      ),
      home: loginpage(),
    );
  }

}



