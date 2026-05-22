import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harry_potter_app/views/login_view.dart';

import '../controllers/auth_controller.dart';
import '../controllers/house_controller.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final AuthController auth = Get.find();
  final HouseController house = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Obx(
          () => Column(
            children: [
              CircleAvatar(
                radius: 40,
                child: Text(
                  auth.username.value[0].toUpperCase(),
                  style: TextStyle(fontSize: 30),
                ),
              ),
              SizedBox(height: 20),
              Text(
                auth.username.value,
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 20),
              Text("Kesan & Pesan TPM"),
              Text(
                "Praktikum sangat seru dan menambah wawasan Flutter.",
              ),
              SizedBox(height: 20),
              Text(
                "Selected House: ${house.selectedHouse.value}",
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  await auth.logout();

                  Get.offAll(LoginPage());
                },
                child: Text("Logout"),
              )
            ],
          ),
        ),
      ),
    );
  }
}