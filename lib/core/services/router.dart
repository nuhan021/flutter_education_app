import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:new_flutter_interview/features/auth/presentation/views/login_screen.dart';
import 'package:new_flutter_interview/features/auth/presentation/views/signup_screen.dart';
import '../../features/dashboard/presentation/views/dashboard_screen.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case LoginScreen.routeName:
      return MaterialPageRoute(builder: (context) => LoginScreen(),);

    case SignupScreen.routeName:
      return MaterialPageRoute(builder: (context) => SignupScreen(),);

    case DashboardScreen.routeName:
      return MaterialPageRoute(builder: (context) => DashboardScreen(),);

    default:
      return MaterialPageRoute(builder: (context) => LoginScreen(),);
  }
}