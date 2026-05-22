import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/spell_controller.dart';

class FavoritePage extends StatelessWidget {
  FavoritePage({super.key});

  final SpellController controller = Get.find<SpellController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Spell"),
      ),
      body: Obx(() {
        if (controller.favorites.isEmpty) {
          return const Center(
            child: Text("Belum ada favorite spell"),
          );
        }

        return ListView.builder(
          itemCount: controller.favorites.length,
          itemBuilder: (context, index) {
            final fav = controller.favorites[index];

            return Card(
              child: ListTile(
                title: Text(fav),
                trailing: IconButton(
                  onPressed: () {
                    controller.toggleFavorite(fav);
                  },
                  icon: const Icon(Icons.delete),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}

