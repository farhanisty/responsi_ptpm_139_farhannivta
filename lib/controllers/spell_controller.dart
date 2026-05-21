import 'package:get/get.dart';
import 'package:responsi/models/spell.dart';
import 'package:responsi/repository/api_spell_repository.dart';
import 'package:responsi/repository/spell_repository.dart';

class SpellController extends GetxController {
  final SpellRepository _spellRepository = ApiSpellRepository();

  final RxList<Spell> _spells = <Spell>[].obs;
  final RxList<Spell> _favSpells = <Spell>[].obs;
  final RxBool _isLoading = true.obs;

  bool get isLoading => _isLoading.value;
  List<Spell> get spells => _spells;
  List<Spell> get favSpells => _favSpells;

  @override
  Future<void> onInit() async {
    final data = await _spellRepository.getSpells();
    _favSpells.assignAll(await _spellRepository.getFavoriteSpells());
    
    _spells.assignAll(data);

    _isLoading.value = false;

    super.onInit();
  }

  Future<void> toggleFavoriteByIndex(int index) async {
    bool isFavorite = _spells[index].isFavorite;

    if(isFavorite) {
      _favSpells.removeWhere(
      (item) => item.index == spells[index].index,
    );
    } else {
      _favSpells.add(spells[index]);
    }

    _spells[index].isFavorite =
      !_spells[index].isFavorite;

    await _spellRepository.toggleFavoriteByIndex(index);

    _spells.refresh();
    _favSpells.refresh();
  }
}