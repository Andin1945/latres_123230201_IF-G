class SpellModel {
  final String name;
  final String description;
  final Map<String, dynamic> raw;

  SpellModel({
    required this.name,
    required this.description,
    required this.raw,
  });

  factory SpellModel.fromJson(Map<String, dynamic> json) {
    return SpellModel(
      name: json['spell']?.toString() ??
          json['name']?.toString() ??
          'Unknown Spell',
      description: json['use']?.toString() ??
          json['description']?.toString() ??
          'No description',
      raw: json,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'raw': raw,
    };
  }

  factory SpellModel.fromMap(Map data) {
    return SpellModel(
      name: data['name']?.toString() ?? 'Unknown Spell',
      description: data['description']?.toString() ?? 'No description',
      raw: Map<String, dynamic>.from(data['raw'] ?? {}),
    );
  }
}
