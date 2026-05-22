import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class FavoriteSpellsView extends StatelessWidget {
  final AppController controller = Get.find<AppController>();

  FavoriteSpellsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Spell')),
      body: Obx(() {
        if (controller.favoriteSpells.isEmpty) {
          return const Center(child: Text('No favorite spells yet.'));
        }
        return ListView.builder(
          itemCount: controller.favoriteSpells.length,
          itemBuilder: (context, index) {
            var spell = controller.favoriteSpells[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ListTile(
                leading: const Icon(Icons.book, color: Colors.black54),
                title: Text(spell['spell'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(spell['use'] ?? ''),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => controller.deleteFavoriteWithNotification(spell['spell']),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}