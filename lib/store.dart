import 'dart:convert';
import 'package:against/decks.dart';
import 'package:against/progress.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final store = AppStore();

class AppStore extends ChangeNotifier {
  late final SharedPreferences _prefs;
  final progress = {for (final d in decks) d.id: DeckProgress()};
  List<String> recent = [];
  String name = '';
  bool dark = false;

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    name = _prefs.getString('name') ?? '';
    dark = _prefs.getBool('dark') ?? false;
    recent = _prefs.getStringList('recent') ?? [];
    for (final e in progress.entries) {
      final raw = _prefs.getString('deck_${e.key}');
      if (raw == null) continue;
      try {
        e.value.load(jsonDecode(raw));
      } catch (error) {
        debugPrint('Bad saved progress for ${e.key}: $error');
      }
    }
  }

  void saveDeck(String id) {
    _prefs.setString('deck_$id', jsonEncode(progress[id]!.toJson()));
    notifyListeners();
  }

  void opened(String id) {
    recent = [id, ...recent.where((r) => r != id)];
    _prefs.setStringList('recent', recent);
    notifyListeners();
  }

  void setName(String v) {
    name = v.trim();
    _prefs.setString('name', name);
    notifyListeners();
  }

  void setDark(bool v) {
    dark = v;
    _prefs.setBool('dark', v);
    notifyListeners();
  }
}
