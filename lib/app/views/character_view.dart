import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/character_controller.dart';
import '../routes/app_pages.dart';
import '../widgets/magic_background.dart';

class CharacterView extends StatelessWidget {
  const CharacterView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CharacterController());
    final authController = Get.find<AuthController>();

    return Scaffold(
      body: MagicBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                child: Row(
                  children: [
                    const Icon(Icons.auto_awesome, color: Color(0xffD6B85A)),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Harry Potter Characters',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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
                    return const Center(child: CircularProgressIndicator());
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: controller.characters.length,
                    itemBuilder: (context, index) {
                      final character = controller.characters[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () {
                            Get.toNamed(
                              Routes.characterDetail,
                              arguments: character,
                            );
                          },
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                children: [
                                  Hero(
                                    tag: character.fullName,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(14),
                                      child: character.image.isNotEmpty
                                          ? Image.network(
                                              character.image,
                                              width: 64,
                                              height: 64,
                                              fit: BoxFit.cover,
                                              errorBuilder: (_, __, ___) {
                                                return _avatarFallback();
                                              },
                                            )
                                          : _avatarFallback(),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          character.fullName,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          character.actor,
                                          style: const TextStyle(
                                            color: Colors.white60,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          character.house,
                                          style: const TextStyle(
                                            color: Color(0xffD6B85A),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(Icons.chevron_right),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: () => Get.toNamed(Routes.spells),
                    icon: const Icon(Icons.menu_book),
                    label: const Text('Open Spells Gallery'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatarFallback() {
    return Container(
      width: 64,
      height: 64,
      color: const Color(0xff2D2446),
      child: const Icon(Icons.person, color: Colors.white54),
    );
  }
}
