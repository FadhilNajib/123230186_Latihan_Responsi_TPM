import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';
import 'favorite_spells_view.dart';

class SpellsView extends StatelessWidget {
  final AppController controller = Get.find<AppController>();

  SpellsView({Key? key}) : super(key: key) {
    controller.fetchSpells();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Spells Gallery'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => Get.to(() => FavoriteSpellsView()),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => controller.logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value)
          return const Center(child: CircularProgressIndicator());
        return GetBuilder<AppController>(
          builder: (ctrl) {
            return ListView.builder(
              itemCount: ctrl.spells.length,
              itemBuilder: (context, index) {
                var spell = ctrl.spells[index];
                bool isFav = ctrl.isFavorite(spell['spell']);

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.book, color: Colors.black54),
                    title: Text(
                      spell['spell'] ?? '',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(spell['use'] ?? ''),
                    trailing: IconButton(
                      icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : Colors.grey,
                      ),
                      onPressed: () => ctrl.toggleFavorite(spell),
                    ),
                  ),
                );
              },
            );
          },
        );
      }),
    );
  }
}
