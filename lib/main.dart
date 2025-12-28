import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_mall/custom_elements/custom_elements.dart';
import 'package:media_mall/route/routes.dart';
import 'package:media_mall/route/screens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Sizer(
        builder: (context, orientation, deviceType) => GetMaterialApp(
          title: 'Media Mall',
          theme: ThemeData(
            fontFamily: 'Poppins',
            scaffoldBackgroundColor: Colors.white,
            appBarTheme: const AppBarTheme(
              color: Colors.white,
            ),
          ),
          debugShowCheckedModeBanner: false,
          getPages: Screens.routes,
          initialRoute: Routes.loginPage,
        ),
    );
  }
}

