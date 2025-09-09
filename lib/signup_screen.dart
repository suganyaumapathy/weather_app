
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'login_screen.dart';

class SignUpScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final box = GetStorage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign Up"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                String email = emailController.text.trim();
                String password = passwordController.text.trim();

                if (email.isNotEmpty && password.isNotEmpty) {
                  box.write('email', email);
                  box.write('password', password);
                  box.write('isLoggedIn', false);
                  Get.snackbar("Success", "Account Created!", snackPosition: SnackPosition.BOTTOM);
                  Get.offAll(LoginScreen());
                } else {
                  Get.snackbar("Error", "Fields cannot be empty", snackPosition: SnackPosition.BOTTOM);
                }
              },
              child: Text("Sign Up"),
            ),
          ],
        ),
      ),
    );
  }
}