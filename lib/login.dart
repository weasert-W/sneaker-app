import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'signup.dart';
import 'home_screen.dart'; // Assuming HomeScreen is the next screen after login

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final String _backendUrl = 'http://127.0.0.1:5000'; // Assuming backend runs on localhost:5000

  Future<void> _login() async {
    final String username = _usernameController.text;
    final String password = _passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      _showErrorDialog('Please enter both username and password.');
      return;
    }

    try {
      final response = await http.post(
        Uri.parse('$_backendUrl/login'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, String>{
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        // Login successful
        final responseData = jsonDecode(response.body);
        print('Login successful: ${responseData['message']}');
        // Navigate to home screen or dashboard
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
      } else {
        // Login failed
        final errorData = jsonDecode(response.body);
        _showErrorDialog(errorData['error'] ?? 'Login failed. Please try again.');
      }
    } catch (e) {
      _showErrorDialog('An error occurred: $e');
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error'),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20.0), // Added padding for better layout
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Center content vertically
              crossAxisAlignment: CrossAxisAlignment.center, // Center content horizontally
              children: [
                // Removed Image widget to fix ImageCodecException
                // Image(
                //   image: AssetImage('assets/images/illustrations/login.png'),
                //   height: 320,
                //   width: 700,
                // ),
                const SizedBox(height: 20), // Added SizedBox for spacing
                const Text(
                  'Login',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 53,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 22),
                TextField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    hintText: 'E-mail',
                    icon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: _passwordController,
                  obscureText: true, // Hide password
                  decoration: const InputDecoration(
                    hintText: 'Password',
                    icon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.center, // Changed to center alignment
                  child: ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15), // Added padding
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18, // Increased font size
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 23),
                const Text(
                  'Don\'t have an account?', // Fixed typo
                  style: TextStyle(fontSize: 14, color: Colors.black), // Increased font size
                ),
                const SizedBox(width: 2),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => Signup()));
                  },
                  child: const Text(
                    'Sign Up', // Changed to Sign Up
                    style: TextStyle(fontSize: 14, color: Colors.blue), // Increased font size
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
