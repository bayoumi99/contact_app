import 'package:contact_app/ui/home_screen.dart';
import 'package:contact_app/ui/start_screen.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const contactApp());
}

class contactApp extends StatelessWidget {
  const contactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        StartScreen.routeName :(context)=> StartScreen(),
        HomeScreen.routeName :(context)=> HomeScreen(),

      },

      initialRoute: StartScreen.routeName,
    );
  }
}