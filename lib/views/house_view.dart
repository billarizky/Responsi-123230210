import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/house_controller.dart';

class HousePage extends StatelessWidget {
  HousePage({super.key});

  final HouseController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Houses"),
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.houses.length,
          itemBuilder: (context, index) {
            final house = controller.houses[index];

            return Card(
              child: ListTile(
                title: Text(house.house),
                subtitle: Text(
                  "Founder: ${house.founder}",
                ),
                leading: Text(
                  house.emoji,
                  style: TextStyle(fontSize: 30),
                ),
                onTap: () {
                  controller.selectHouse(house.house);

                  Get.snackbar(
                    "Success",
                    "House dipilih",
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}