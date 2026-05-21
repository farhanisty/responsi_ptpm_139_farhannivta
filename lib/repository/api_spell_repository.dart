import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:responsi/models/spell.dart';
import 'package:responsi/repository/spell_repository.dart';
import 'package:responsi/services/auth_service.dart';

class ApiSpellRepository implements SpellRepository {
  final box =
    Hive.box('favorites');

  @override
  Future<List<Spell>> getFavoriteSpells() async {
    List<Spell> allSpells =  await getSpells();
    List<Spell> favoriteSpells = [];

    List<int> favoriteIds = await _getItems();

    for (var id in favoriteIds) {
      favoriteSpells.add(allSpells[id]);
    }

    return favoriteSpells;
  }

  @override
  Future<List<Spell>> getSpells() async {
    final response = await http.get(
      Uri.parse("https://potterapi-fedeperin.vercel.app/en/spells")
    );

    if(response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List<Spell> spells = data
        .map<Spell>((json) => Spell.fromJson(json)
      ).toList();

      List<int> favoriteIds = await _getItems();

      for (var id in favoriteIds) {
        spells[id].isFavorite = true;
      }

      return spells;
    }

    return [];
  }

  @override
  Future<void> toggleFavoriteByIndex(int index) async {
    List<int> favorites = await _getItems();

    bool isFavorite = favorites.contains(index);

    if(isFavorite) {
      _deleteItem(index);
    } else {
      _addItem(index);
    }
  }

  Future<List<int>> _getItems() async {
    final username = await AuthService.instance.getUsername();
    final List<int> favoriteIds =
    List<int>.from(
      box.get(
        username,
        defaultValue: [],
      ),
    );

    return favoriteIds;
  }

  void _addItem(int id) async {
    final username = await AuthService.instance.getUsername();
    final List<int> favoriteIds =
    await _getItems();

    favoriteIds.add(id);

    await box.put(
      username,
      favoriteIds,
    );
  }


  void _deleteItem(int id) async {
    final username = await AuthService.instance.getUsername();
    final List<int> favoriteIds =
    await _getItems();

    favoriteIds.remove(id);

    await box.put(
      username,
      favoriteIds,
    );
  }
}