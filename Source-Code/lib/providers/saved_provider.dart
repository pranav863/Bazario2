import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../services/storage_service.dart';

class SavedItem {
  const SavedItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
  });

  final String id;
  final String type; // 'Market', 'Historic Fact', 'Learning Material'
  final String title;
  final String subtitle;

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'title': title,
        'subtitle': subtitle,
      };

  factory SavedItem.fromJson(Map<String, dynamic> json) => SavedItem(
        id: json['id'] as String,
        type: json['type'] as String,
        title: json['title'] as String,
        subtitle: json['subtitle'] as String,
      );
}

class SavedProvider extends ChangeNotifier {
  SavedProvider({this.storage = const StorageService()});

  static const String _storageKey = 'bazario_saved_items';

  final StorageService storage;
  final List<SavedItem> _items = [];

  List<SavedItem> get items => List.unmodifiable(_items);

  bool isSaved(String id) => _items.any((item) => item.id == id);

  Future<void> load() async {
    final raw = await storage.readString(_storageKey);
    if (raw == null || raw.isEmpty) return;
    final decoded = jsonDecode(raw) as List<dynamic>;
    _items
      ..clear()
      ..addAll(decoded.map((e) => SavedItem.fromJson(e as Map<String, dynamic>)));
    notifyListeners();
  }

  Future<void> _persist() async {
    final encoded = jsonEncode(_items.map((e) => e.toJson()).toList());
    await storage.saveString(_storageKey, encoded);
  }

  Future<void> toggle(SavedItem item) async {
    final index = _items.indexWhere((existing) => existing.id == item.id);
    if (index >= 0) {
      _items.removeAt(index);
    } else {
      _items.add(item);
    }
    notifyListeners();
    await _persist();
  }

  Future<void> remove(String id) async {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
    await _persist();
  }
}
