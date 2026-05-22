import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/spell_controller.dart';
import 'favorite_view.dart';

class SpellPage extends StatelessWidget {
  SpellPage({super.key});

  final SpellController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Spell"),
        actions: [
          IconButton(
            onPressed: () {
              Get.to(FavoritePage());
            },
            icon: Icon(Icons.favorite),
          )
        ],
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.spells.length,
          itemBuilder: (context, index) {
            final spell = controller.spells[index];

            return Card(
              child: ListTile(
                title: Text(spell.spell),
                subtitle: Text(spell.use),
                trailing: IconButton(
                  onPressed: () {
                    controller.toggleFavorite(spell.spell);
                  },
                  icon: Icon(
                    controller.favorites.contains(spell.spell)
                        ? Icons.favorite
                        : Icons.favorite_border,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}