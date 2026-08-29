import 'package:assignment_taskmanager/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyTaskManager extends StatefulWidget {
  const MyTaskManager({super.key});

  @override
  State<MyTaskManager> createState() => _MyTaskManagerState();
}

class _MyTaskManagerState extends State<MyTaskManager> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, context){
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          routes: {
            '/SplashScreen' : (context) => SplashScreen(),
          },

          initialRoute: '/SplashScreen',
        );
      },
    );
  }
}

