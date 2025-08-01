import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// import 'package:shared_preferences/shared_preferences.dart';
import 'package:shipsecure_qc/home.dart';
import 'package:shipsecure_qc/service/login%20service.dart'; // For storing session

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailController.text = "Administrator";
    _passwordController.text = "Mvdf@cloud";
  }

  // IMPORTANT: Replace with your actual ERPNext URL
  final String _erpnextBaseUrl =
      'http://192.168.1.143:8000'; // e.g., 'http://localhost:8000' or 'https://your-domain.erpnext.cloud'

  Future<void> _login() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final String email = _emailController.text;
    final String password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter both email and password.';
        _isLoading = false;
      });
      return;
    }

    try {
      final response = await http.post(
        Uri.parse('$_erpnextBaseUrl/api/method/frappe.auth.login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'usr': email,
          'pwd': password,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        if (data['message'] == 'Logged In') {
          // Store session cookies or user data if needed (e.g., in SharedPreferences)
          // For now, let's just navigate. In a real app, you'd want to store something
          // like the `sid` cookie if you're not using token-based auth for subsequent requests.

          // Example of storing session ID (if ERPNext sends one in headers)
          final String? setCookieHeader = response.headers['set-cookie'];
          if (setCookieHeader != null) {
            // final SharedPreferences prefs =
            //     await SharedPreferences.getInstance();
            // You'll need to parse the cookie string to extract the 'sid'
            // This is a basic example, a more robust solution would parse all cookies
            final RegExp sidRegex = RegExp(r'sid=([^;]+)');
            final match = sidRegex.firstMatch(setCookieHeader);
            if (match != null) {
              final String sid = match.group(1)!;
              // await prefs.setString('session_id', sid);
              print('Session ID stored: $sid'); // For debugging
            }
          }

          if (mounted) {
            Navigator.pushReplacementNamed(context, '/home');
          }
        } else {
          setState(() {
            _errorMessage = 'Login failed: ${data['message']}';
          });
        }
      } else if (response.statusCode == 403) {
        setState(() {
          _errorMessage = 'Invalid email or password.';
        });
      } else {
        setState(() {
          _errorMessage = 'Server error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'An error occurred: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16.0),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 24.0),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed:
                          // _login,
                          () async {
                        String? value = await LoginService.loginToERPNext(
                            _emailController.text, _passwordController.text);
                        if (value != null) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    HomeScreen(sessionId: value)),
                          );
                        }
                      },
                      child: const Text('Login'),
                    ),
              if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(top: 16.0),
                  child: Text(
                    _errorMessage!,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
