import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_mall/route/routes.dart';
import 'package:media_mall/screens/auth/login_page.dart';


class Screens{

  static final routes = [
    GetPage(name: Routes.loginPage, page: () => LoginPage(),),
  ];

}
