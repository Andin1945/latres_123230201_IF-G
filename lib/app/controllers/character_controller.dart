import 'package:get/get.dart';

import '../models/character_model.dart';
import '../services/api_service.dart';

class CharacterController extends GetxController {
  final ApiService apiService = ApiService();

  RxBool isLoading = false.obs;
  RxList<CharacterModel> characters = <CharacterModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchCharacters();
  }

  Future<void> fetchCharacters() async {
    try {
      isLoading.value = true;
      characters.value = await apiService.getCharacters();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load character data');
    } finally {
      isLoading.value = false;
    }
  }
}
