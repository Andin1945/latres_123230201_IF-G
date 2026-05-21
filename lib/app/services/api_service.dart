import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/character_model.dart';
import '../models/spell_model.dart';

class ApiService {
  static const String characterUrl =
      'https://potterapi-fedeperin.vercel.app/en/characters';

  static const String spellsUrl =
      'https://potterapi-fedeperin.vercel.app/en/spells';

  Future<List<CharacterModel>> getCharacters() async {
    final response = await http.get(Uri.parse(characterUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => CharacterModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load characters');
    }
  }

  Future<List<SpellModel>> getSpells() async {
    final response = await http.get(Uri.parse(spellsUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => SpellModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load spells');
    }
  }
}
