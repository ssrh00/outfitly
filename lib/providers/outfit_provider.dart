
import 'package:flutter/material.dart';

import '../models/outfit_model.dart';
import '../services/database_service.dart';

class OutfitProvider extends ChangeNotifier {

  final List<OutfitModel> _outfits = [];

  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;

  List<OutfitModel> get outfits {
    return List.unmodifiable(_outfits);
  }

  int get totalOutfits => _outfits.length;

  Future<void> loadOutfits() async {

    final savedOutfits =
        await DatabaseService.instance.getAllOutfits();

    _outfits
      ..clear()
      ..addAll(savedOutfits);

    _isLoaded = true;

    notifyListeners();
  }

  // get all favourite outfits
  List<OutfitModel> get favouriteOutfits {
    return _outfits
        .where((outfit) => outfit.isFavourite)
        .toList();
  }

  // get total favourite outfits
  int get totalFavourites {
    return favouriteOutfits.length;
  }

  // add outfit n save it to SQLite
  Future<void> addOutfit(OutfitModel outfit) async {

    await DatabaseService.instance.insertOutfit(outfit);

    _outfits.add(outfit);

    notifyListeners();
  }

  // delete outfit from SQLite and Provider
  Future<void> deleteOutfit(String id) async {

    await DatabaseService.instance.deleteOutfit(id);

    _outfits.removeWhere(
      (outfit) => outfit.id == id,
    );

    notifyListeners();
  }

  OutfitModel? getOutfitById(String id) {

    try {
      return _outfits.firstWhere(
        (outfit) => outfit.id == id,
      );
    } catch (e) {
      return null;
    }
  }

  // toggle favourite n save the change to SQLite
  Future<void> toggleFavourite(String id) async {

    final index = _outfits.indexWhere(
      (outfit) => outfit.id == id,
    );

    if (index != -1) {

      final outfit = _outfits[index];

      // create updated outfit
      final updatedOutfit = OutfitModel(
        id: outfit.id,
        name: outfit.name,
        clothingIds: outfit.clothingIds,
        createdAt: outfit.createdAt,
        isFavourite: !outfit.isFavourite,
      );

      // save updated favourite status
      await DatabaseService.instance.updateOutfit(updatedOutfit);

      _outfits[index] = updatedOutfit;

      notifyListeners();
    }
  }

  // clear all outfits from SQLite and Provider
  Future<void> clearOutfits() async {

    final db = await DatabaseService.instance.database;

    await db.delete('outfits');

    _outfits.clear();

    notifyListeners();
  }
}
