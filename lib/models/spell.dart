class Spell {
  final String spell;
  final String use;
  final int index;
  bool isFavorite = false;

  Spell({
    required this.spell,
    required this.use,
    required this.index
  });

  factory Spell.fromJson(
    Map<String, dynamic> json
  ) {
    return Spell(
      spell: json["spell"],
      use: json["use"],
      index: json["index"]
    );
  }
}