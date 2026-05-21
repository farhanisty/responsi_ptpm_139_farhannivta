import 'package:responsi/models/spell.dart';

abstract interface class SpellRepository {
  Future<List<Spell>> getSpells();

  Future<void> toggleFavoriteByIndex(int index);

  Future<List<Spell>> getFavoriteSpells();
}