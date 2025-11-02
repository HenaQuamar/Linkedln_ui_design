import 'dart:async';

import 'package:flutter/material.dart';
import 'package:linkding_ui/home_screen.dart';

class SplaceScreen extends StatefulWidget {
  const SplaceScreen({super.key});

  @override
  State<SplaceScreen> createState() => _SplaceScreenState();
}

class _SplaceScreenState extends State<SplaceScreen> {
  @override
  void initState() {
    Timer( Duration(seconds: 3), () {
       Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
       super.initState();
    },);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // child: TweenAnimationBuilder(
        //   tween: Tween<double>(begin: 0.0, end: 1.0),
        //   duration: Duration(seconds: 10),
        //   builder: (context, value, child) {
        //     return Transform.scale(
        //       scale: value,
        //       child: child,
        //     );
        //   },
          child: Image.asset("assets/images/img_1.png"),
        ),

    );
  }
}
