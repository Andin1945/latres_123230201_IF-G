import 'package:get/get.dart';

import '../views/login_view.dart';
import '../views/character_view.dart';
import '../views/character_detail_view.dart';
import '../views/spells_view.dart';
import '../views/favorite_spells_view.dart';

class Routes {
  static const login = '/login';
  static const characters = '/characters';
  static const characterDetail = '/character-detail';
  static const spells = '/spells';
  static const favorites = '/favorites';
}

class AppPages {
  static final pages = [
    GetPage(name: Routes.login, page: () => const LoginView()),
    GetPage(name: Routes.characters, page: () => const CharacterView()),
    GetPage(name: Routes.characterDetail, page: () => const CharacterDetailView()),
    GetPage(name: Routes.spells, page: () => const SpellsView()),
    GetPage(name: Routes.favorites, page: () => const FavoriteSpellsView()),
  ];
}
