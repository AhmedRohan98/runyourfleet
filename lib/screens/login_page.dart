import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dashboard_page.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  // Set the base URL based on the platform.
  // We prioritize localhost for web because 10.0.2.2 is Android-emulator specific.
  static String get baseUrl {
    if (kIsWeb) {
      return "http://localhost:5000"; 
    } 
    // Fallback for Android Emulator (10.0.2.2) vs other devices.
    // In a real device you'd need the actual LAN IP of the computer.
    return "http://10.0.2.2:5000";
  }

  Future<void> _login() async {
    final String username = _usernameController.text.trim();
    final String password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      _showError("Please enter both username and password");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final Uri uri = Uri.parse('$baseUrl/api/auth/login');
      
      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': username,
          'password': password,
        }),
      );

      print("Login Status: ${response.statusCode}");
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (mounted) {
           Navigator.of(context).push(
             MaterialPageRoute(
               builder: (context) => const DashboardPage(),
             ),
           );
        }
      } else {
        _showError("Login failed with status code: ${response.statusCode}");
      }
    } catch (e) {
      String extraHelp = "";
      if (e.toString().contains("Failed to fetch") || e.toString().contains("Connection refused")) {
         extraHelp = "\n\nMake sure the ASP.NET backend is running!";
         if (kIsWeb) {
            extraHelp += " And check CORS configuration (Browsers block this by default).";
         }
      }
      _showError("Connection error: $e$extraHelp");
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showError(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Error"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Colors extracted from CSS
    const Color primaryBlue = Color(0xFF2a93aa);
    const Color successGreen = Color(0xFF91c959);
    const Color textColor = Color(0xFF6a6c6f);
    const Color borderColor = Color(0xFFeaeaea);

    // Text styles
    const TextStyle labelStyle = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 13,
      color: textColor,
    );
    const TextStyle helpStyle = TextStyle(
      fontSize: 11, // "small" class equivalent
      color: Color(0xFF737373), // approximate help-block color
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Logo
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Image.asset(
                    'lib/assets/runyourfleet.png',
                    width: 320,
                    height: 95,
                  ),
                ),
                
                // LOGIN Header
                const Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: Text(
                    "LOGIN",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24, // h3 approximate
                      fontWeight: FontWeight.w200,
                      color: textColor,
                    ),
                  ),
                ),

                // Panel (hpanel)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: borderColor),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20), // panel-body padding
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Username Field
                        const Padding(
                          padding: EdgeInsets.only(bottom: 5),
                          child: Text("User Name", style: labelStyle),
                        ),
                        TextField(
                          controller: _usernameController,
                          decoration: InputDecoration(
                            hintText: "example@gmail.com",
                            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                            contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                            isDense: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: borderColor),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: borderColor),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: primaryBlue),
                            ),
                          ),
                          style: const TextStyle(fontSize: 13, color: textColor),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(top: 5, bottom: 15),
                          child: Text("Your email address", style: helpStyle),
                        ),

                        // Password Field
                        const Padding(
                          padding: EdgeInsets.only(bottom: 5),
                          child: Text("Password", style: labelStyle),
                        ),
                        TextField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: "*********",
                            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                            contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                            isDense: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: borderColor),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: borderColor),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide: const BorderSide(color: primaryBlue),
                            ),
                          ),
                          style: const TextStyle(fontSize: 13, color: textColor),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(top: 5, bottom: 20),
                          child: Text("Your strong password", style: helpStyle),
                        ),

                        // Login Button
                        ElevatedButton(
                          onPressed: _isLoading ? null : _login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: successGreen,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(3),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            elevation: 0,
                          ),
                          child: _isLoading 
                            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                            : const Text("Login", style: TextStyle(fontSize: 14)),
                        ),
                        
                        const SizedBox(height: 10),

                        // Signup Prompt
                        const Text(
                          "Please click below for Sign Up Process",
                          style: helpStyle,
                        ),
                        const SizedBox(height: 5),
                        
                        // Signup Button
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryBlue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(3),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            elevation: 0,
                          ),
                          child: const Text("Signup", style: TextStyle(fontSize: 14)),
                        ),

                        const SizedBox(height: 10),

                        // Forgot Password
                        const Text(
                          "Forgotten your password?",
                          style: helpStyle,
                        ),
                        InkWell(
                          onTap: () {},
                          child: const Padding(
                            padding: EdgeInsets.only(top: 5),
                            child: Text(
                              "Click here for a reminder by email",
                              style: TextStyle(
                                fontSize: 11,
                                color: primaryBlue,
                              ),
                            ),
                          ),
                        ),
                      ],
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
