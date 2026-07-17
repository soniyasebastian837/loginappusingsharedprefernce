import 'package:flutter/material.dart';
import 'package:loginappusingsharedprefernce/home.dart';
import 'package:loginappusingsharedprefernce/splash.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SharedPreferences datastoring = await SharedPreferences.getInstance();

  bool remeber = datastoring.getBool("login") ?? false;
  runApp(MyApp(remeber: remeber));
}

class MyApp extends StatelessWidget {
  final bool remeber;

  const MyApp({super.key, required this.remeber});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: remeber ? Splash() : Homescreen(),
    );
  }
}
