import 'package:fitness_buddy_mobile/views/getStart_screen.dart';
import 'package:fitness_buddy_mobile/views/register_screen.dart';
import 'package:flutter/material.dart';
import '../views/login_screen.dart';

class Routes {
  static const String getStart = '/get-start';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String initial = getStart;

  static Map<String,WidgetBuilder> getRoutes(){
    return{
      getStart:(context) => const GetStartedScreen(),
      login:(context) => const LoginScreen(),
      register: (context) => const RegisterScreen(),
    };
  }
}
