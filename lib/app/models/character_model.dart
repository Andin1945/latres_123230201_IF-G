class CharacterModel {
  final Map<String, dynamic> raw;

  CharacterModel({required this.raw});

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(raw: json);
  }

  String get fullName =>
      raw['fullName']?.toString() ??
      raw['nickname']?.toString() ??
      raw['name']?.toString() ??
      'Unknown Character';

  String get actor =>
      raw['interpretedBy']?.toString() ??
      raw['actor']?.toString() ??
      'Unknown Actor';

  String get image =>
      raw['image']?.toString() ??
      raw['hogwartsImage']?.toString() ??
      '';

  String get house =>
      raw['hogwartsHouse']?.toString() ??
      raw['house']?.toString() ??
      'Unknown House';
}
