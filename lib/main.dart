import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:project5_firebase_authentication/auth/login_page.dart';
import 'package:project5_firebase_authentication/auth/signup_page.dart';
import 'package:project5_firebase_authentication/firebase_options.dart';

void main() async{
  final WidgetsBinding binding = WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}


