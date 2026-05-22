import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/house_model.dart';

class HouseController extends GetxController {
  RxList<HouseModel> houses = <HouseModel>[].obs;

  RxString selectedHouse = ''.obs;

  @override
  void onInit() {
    fetchHouse();
    loadHouse();
    super.onInit();
  }

  void fetchHouse() async {
    final response = await http.get(
      Uri.parse("https://potterapi-fedeperin.vercel.app/en/houses"),
    );

    final data = jsonDecode(response.body);

    houses.value =
        List.from(data).map((e) => HouseModel.fromJson(e)).toList();
  }

  void selectHouse(String house) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString('house', house);

    selectedHouse.value = house;
  }

  void loadHouse() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    selectedHouse.value = prefs.getString('house') ?? '';
  }
}