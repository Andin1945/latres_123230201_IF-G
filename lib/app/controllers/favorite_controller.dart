import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/spell_model.dart';
import '../services/notification_service.dart';

class FavoriteController extends GetxController {
  final Box box = Hive.box('favorite_spells');

  RxList<SpellModel> favorites = <SpellModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    final data = box.values.map((e) {
      return SpellModel.fromMap(Map<String, dynamic>.from(e));
    }).toList();

    favorites.value = data;
  }

  bool isFavorite(String spellName) {
    return favorites.any((item) => item.name == spellName);
  }

  Future<void> toggleFavorite(SpellModel spell) async {
    if (isFavorite(spell.name)) {
      await removeFavorite(spell, showNotification: false);

      Get.snackbar(
        'Removed!',
        '${spell.name} removed from fav list!',
        snackPosition: SnackPosition.TOP,
      );
    } else {
      await box.put(spell.name, spell.toJson());
      loadFavorites();

      Get.snackbar(
        'Add!',
        '${spell.name} successfully added to fav list!',
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  Future<void> removeFavorite(
    SpellModel spell, {
    bool showNotification = true,
  }) async {
    await box.delete(spell.name);
    loadFavorites();

    Get.snackbar(
      'Delete notification - now',
      'You deleted ${spell.name} from your fav list!',
      snackPosition: SnackPosition.TOP,
    );

    if (showNotification && !kIsWeb) {
      await NotificationService.showDeleteNotification(spell.name);
    }
  }
}
