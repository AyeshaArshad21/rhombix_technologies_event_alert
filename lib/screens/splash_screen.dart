import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Center(
        child: Text(
          "Event Alert App",
          style: TextStyle(
            fontSize: 30.sp, 
            fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
