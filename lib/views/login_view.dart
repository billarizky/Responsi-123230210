import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import 'home_view.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final userC = TextEditingController();
  final passC = TextEditingController();

  final AuthController auth = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: userC,
              decoration: InputDecoration(
                labelText: "Username",
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: passC,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                bool success =
                    await auth.login(userC.text, passC.text);

                if (success) {
                  Get.offAll(HomePage());
                }
              },
              child: Text("Login"),
            )
          ],
        ),
      ),
    );
  }
}