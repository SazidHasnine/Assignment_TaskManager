import 'package:assignment_taskmanager/providers/task_provider.dart';
import 'package:assignment_taskmanager/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class MyTaskManager extends StatefulWidget {
  const MyTaskManager({super.key});

  @override
  State<MyTaskManager> createState() => _MyTaskManagerState();
}

class _MyTaskManagerState extends State<MyTaskManager> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => TaskProvider())],
      child: ScreenUtilInit(
        designSize: Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, context){
          return MaterialApp(
            debugShowCheckedModeBanner: false,

            theme: ThemeData(
              primarySwatch: Colors.blue,
              useMaterial3: true,
            ),
      
            routes: {
              '/SplashScreen' : (context) => SplashScreen(),
            },
      
            initialRoute: '/SplashScreen',
          );
        },
      ),
    );
  }
}

