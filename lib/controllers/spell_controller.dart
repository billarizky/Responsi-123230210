import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/spell_model.dart';

class SpellController extends GetxController {
  RxList<SpellModel> spells = <SpellModel>[].obs;
  RxList<String> favorites = <String>[].obs;

  @override
  void onInit() {
    fetchSpell();
    loadFavorite();
    super.onInit();
  }

  void fetchSpell() async {
    final response = await http.get(
      Uri.parse("https://potterapi-fedeperin.vercel.app/en/spells"),
    );

    final data = jsonDecode(response.body);

    spells.value =
        List.from(data).map((e) => SpellModel.fromJson(e)).toList();
  }

  void toggleFavorite(String spell) async {
    if (favorites.contains(spell)) {
      favorites.remove(spell);
    } else {
      favorites.add(spell);
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();

    prefs.setStringList('favorites', favorites);
  }

  void loadFavorite() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    favorites.value = prefs.getStringList('favorites') ?? [];
  }
}