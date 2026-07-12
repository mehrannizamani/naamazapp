import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../domain/models/city.dart';

class CityRepository {
  List<City> _cities = const [];

  List<City> get cities => _cities;

  Future<void> load() async {
    final raw = await rootBundle.loadString('assets/data/cities_pk.json');
    final decoded = jsonDecode(raw) as List<dynamic>;
    _cities =
        decoded.map((e) => City.fromJson(e as Map<String, dynamic>)).toList();
  }

  City? byId(String id) {
    for (final c in _cities) {
      if (c.id == id) return c;
    }
    return null;
  }
}
