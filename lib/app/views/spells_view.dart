import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/favorite_controller.dart';
import '../controllers/spells_controller.dart';
import '../routes/app_pages.dart';
import '../widgets/magic_background.dart';

class SpellsView extends StatelessWidget {
  const SpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SpellsController());
    final favoriteController = Get.find<FavoriteController>();
    final authController = Get.find<AuthController>();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xffD6B85A),
        foregroundColor: Colors.black,
        onPressed: () => Get.toNamed(Routes.favorites),
        child: const Icon(Icons.favorite),
      ),
      body: MagicBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                child: Row(
                  children: [
                    const Icon(Icons.menu_book, color: Color(0xffD6B85A)),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Harry Potter Spells Gallery',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Get.toNamed(Routes.characters),
                      icon: const Icon(Icons.people),
                    ),
                    IconButton(
                      onPressed: authController.logout,
                      icon: const Icon(Icons.logout),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (controller.spells.isEmpty) {
                    return const Center(
                      child: Text(
                        'Data spell belum tersedia',
                        style: TextStyle(color: Colors.white60),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: controller.spells.length,
                    itemBuilder: (context, index) {
                      final spell = controller.spells[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 14),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xff2D2446),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.bolt,
                              color: Color(0xffD6B85A),
                            ),
                          ),
                          title: Text(
                            spell.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            spell.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white60),
                          ),
                          trailing: Obx(() {
                            final isFav = favoriteController.favorites
                                .any((item) => item.name == spell.name);

                            return IconButton(
                              onPressed: () {
                                favoriteController.toggleFavorite(spell);
                              },
                              icon: Icon(
                                isFav
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isFav
                                    ? Colors.redAccent
                                    : Colors.white54,
                              ),
                            );
                          }),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
