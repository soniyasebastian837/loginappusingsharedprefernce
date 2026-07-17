import 'package:flutter/material.dart';
import 'package:loginappusingsharedprefernce/splash.dart';
import 'package:loginappusingsharedprefernce/signup.dart';
import 'package:loginappusingsharedprefernce/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();

  bool remeber = false;
  void login() async {
    SharedPreferences datastoring = await SharedPreferences.getInstance();
    String storedemail = datastoring.getString("email") ?? "";
    String storedpassword = datastoring.getString("password") ?? "";
    if (emailcontroller.text == storedemail &&
        passwordcontroller.text == storedpassword) {
      if (remeber) {
        datastoring.setBool("remeber", true);
      } else {
        datastoring.setBool("remeber", false);
      }
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Splash()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("invaild credetinal")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.purpleAccent, // Purple
              Colors.tealAccent, // Blue
              Colors.blue, // Teal
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              child: Column(
                children: [
                  Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Login to your account",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 134, 128, 128),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text("Email", style: TextStyle(color: Colors.black)),
                  ),

                  TextFormField(
                    controller: emailcontroller,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelStyle: TextStyle(color: Colors.white),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(
                      "Password",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  TextFormField(
                    controller: passwordcontroller,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelStyle: TextStyle(color: Colors.white),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                  CheckboxListTile(
                    value: remeber,
                    onChanged: (value) {
                      setState(() {
                        remeber = value!;
                      });
                    },
                    title: Text("Remeber Me"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      login();
                    },
                    child: Text("login", style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      side: BorderSide(color: Colors.black),
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have  an account?"),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Signup()),
                          );
                        },
                        child: Text(
                          "Signup",
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 250,
                    child: Image(
                      image: NetworkImage(
                        "https://cdn.prod.website-files.com/603d1ab751f8514b6baee231/671269d1211969d5da540899_Illustration%20personnalisable%20Login%20Bro.png",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
