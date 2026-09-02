import 'package:assignment_taskmanager/utils/asset_paths.dart';
import 'package:assignment_taskmanager/widgets/screen_bg.dart';
import 'package:flutter/material.dart';

import 'task_list_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    moveToNextScreen();
  }

  Future<void> moveToNextScreen() async {
    await Future.delayed(Duration(seconds: 3));
    
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => TaskListScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBg(
        child: Center(
          child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              // crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
              Image.asset(AssetPaths.logo, height: 220, width: 220),
              SizedBox(height: 20,),
              Text('Wait a moment...', style: TextStyle(fontSize: 18, color: Colors.black),),
              // Text('Taking your app'),
              CircularProgressIndicator(),
            ]
          ),
        ),
      ),
    );
  }
}
