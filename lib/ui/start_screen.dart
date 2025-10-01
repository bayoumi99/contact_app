import 'dart:async';
import 'package:animate_do/animate_do.dart';
import 'package:contact_app/ui/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:contact_app/app_color.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});
  static const String routeName = 'start Screen';

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5),(){
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    });
  }
  @override
  Widget build(BuildContext context) {
    var mediaQuery =MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColor.darkBlue,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child:
            Center(child:
            Image.asset('assets/image/Group 6.png',
              width: mediaQuery.width *0.4,fit: BoxFit.contain,).zoomIn().slideUp()
            )
            ),

          ],
        ),
      ),
    );
  }
}