import 'package:flutter/material.dart';
import 'login.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                Image(
                  image: AssetImage('assets/images/illustrations/signup.png'),
                  width: 730,
                  height: 280,
                ),
                SizedBox(height: 2),
                Text(
                  'Sign Up',
                  style: TextStyle(
                    fontSize: 53,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 17),
                Form(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'First name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Form(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Last name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(height: 27),
                Form(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'E-mail',
                      icon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Form(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Password',
                      icon: Icon(Icons.lock),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(height: 18),
                Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                    ),
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 23),
                Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: Text(
                    'Already have an account?',
                    style: TextStyle(fontSize: 8, color: Colors.black),
                  ),
                ),
                Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => LoginScreen()),
                      );
                    },
                    child: Text(
                      'Login',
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
