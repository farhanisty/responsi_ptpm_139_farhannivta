import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsi/services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  final AuthService authService = AuthService.instance;

  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    check();
    
    super.initState();
  }

  Future<void> check() async {
    if(await AuthService.instance.isLoggedIn()) {
      Get.offAllNamed("/book");
    }
  }

  Future<void> loginAttempt() async {
    final String username = usernameController.text;
    final String password = passwordController.text;


    if(await widget.authService.login(username, password)) {
      Get.snackbar(
        "Success", 
        "Log in successfully",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3)
      );

      Get.offNamed("/book");
    } else {
      Get.snackbar(
        "Failed", 
        "Log in failed",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: Duration(seconds: 3)
      );
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.all(14),
            child: Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Login"),
                    TextField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        labelText: "Username"
                      ),
                    ),
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Password"
                      ),
                    ),
                    SizedBox(
                      height: 12,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          loginAttempt();
                        }, 
                        child: Text("Login")
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        )
      ),
    );
  }
}