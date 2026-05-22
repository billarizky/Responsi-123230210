import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import 'house_view.dart';
import 'login_view.dart';
import 'profile_view.dart';
import 'spell_view.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final AuthController auth = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Harry Potter App"),
        actions: [
          IconButton(
            onPressed: () async {
              await auth.logout();
              Get.offAll(LoginPage());
            },
            icon: Icon(Icons.logout),
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            menuButton("Spells", SpellPage()),
            menuButton("Houses", HousePage()),
            menuButton("Profile", ProfilePage()),
          ],
        ),
      ),
    );
  }

  Widget menuButton(String title, Widget page) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Get.to(page);
        },
        child: Text(title),
      ),
    );
  }
}