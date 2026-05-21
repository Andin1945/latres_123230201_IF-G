import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/character_model.dart';
import '../widgets/magic_background.dart';

class CharacterDetailView extends StatelessWidget {
  const CharacterDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final CharacterModel character = Get.arguments;

    return Scaffold(
      body: MagicBackground(
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 360,
                pinned: true,
                backgroundColor: const Color(0xff100B1F),
                title: Text(character.fullName),
                flexibleSpace: FlexibleSpaceBar(
                  background: Hero(
                    tag: character.fullName,
                    child: character.image.isNotEmpty
                        ? Image.network(
                            character.image,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) {
                              return const Icon(Icons.person, size: 120);
                            },
                          )
                        : const Icon(Icons.person, size: 120),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(18),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      Text(
                        character.fullName,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        character.actor,
                        style: const TextStyle(
                          color: Color(0xffD6B85A),
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ...character.raw.entries.map((entry) {
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    entry.key,
                                    style: const TextStyle(
                                      color: Colors.white60,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Text(
                                    entry.value.toString(),
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
