import 'package:flutter/material.dart';
import 'signup.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                Image(
                  image: AssetImage('assets/images/illustrations/login.png'),
                  height: 320,
                  width: 700,
                ),

                Text(
                  'Login',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 53,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 22),
                Form(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'E-mail',
                      icon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(height: 18),
                Form(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Password',
                      icon: Icon(Icons.lock),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text('Login', style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                    )),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                    ),
                  ),
                ),
                SizedBox(height: 23),
                Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: Text(
                    'Dont have an account?',
                    style: TextStyle(fontSize: 8, color: Colors.black),
                  ),
                ),
                SizedBox(width: 2),
                Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => Signup()));
                    },
                    child: Text(
                      'SignUp',
                      style: TextStyle(fontSize: 8, color: Colors.blue),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
