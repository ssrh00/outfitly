
import 'package:flutter/material.dart';

import '../models/clothing_model.dart';
import '../services/database_service.dart';

class ClothingProvider extends ChangeNotifier {

  // temp list to store clothing items
  final List<ClothingModel> _clothingItems = [];

  // prevent multiple database loading operations.
  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;

  List<ClothingModel> get clothingItems {
    return List.unmodifiable(_clothingItems);
  }

  // total number of clothing items
  int get totalClothing {
    return _clothingItems.length;
  }

  // get all favourite clothing
  List<ClothingModel> get favouriteClothing {
    return _clothingItems
        .where((item) => item.isFavourite)
        .toList();
  }

  // get total favourite clothing count
  int get totalFavourites {
    return favouriteClothing.length;
  }

  // load clothing from SQLite
  Future<void> loadClothing() async {

    final items = await DatabaseService.instance.getAllClothing();

    _clothingItems
      ..clear()
      ..addAll(items);

    _isLoaded = true;

    notifyListeners();
  }

  // add new clothing n save it to SQLite
  Future<void> addClothing(ClothingModel clothing) async {

    await DatabaseService.instance.insertClothing(clothing);

    _clothingItems.add(clothing);

    notifyListeners();
  }

  // update existing clothing in SQLite and Provider
  Future<void> updateClothing(ClothingModel updatedClothing) async {

    final index = _clothingItems.indexWhere(
      (item) => item.id == updatedClothing.id,
    );

    if (index != -1) {

      await DatabaseService.instance.updateClothing(updatedClothing);

      _clothingItems[index] = updatedClothing;

      notifyListeners();
    }
  }

  // toggle favourite save the change
  Future<void> toggleFavourite(String id) async {

    final index = _clothingItems.indexWhere(
      (item) => item.id == id,
    );

    if (index != -1) {

      final clothing = _clothingItems[index];

      final updatedClothing = clothing.copyWith(
        isFavourite: !clothing.isFavourite,
      );

      await DatabaseService.instance.updateClothing(updatedClothing);

      _clothingItems[index] = updatedClothing;

      notifyListeners();
    }
  }

  // delete clothing from SQLite and Provider
  Future<void> deleteClothing(String id) async {

    await DatabaseService.instance.deleteClothing(id);

    _clothingItems.removeWhere(
      (item) => item.id == id,
    );

    notifyListeners();
  }

  // find clothing item 
  ClothingModel? getClothingById(String id) {

    try {
      return _clothingItems.firstWhere(
        (item) => item.id == id,
      );
    } catch (e) {
      return null;
    }
  }

  // get clothing items by category
  List<ClothingModel> getByCategory(String category) {

    if (category == 'All') {
      return clothingItems;
    }

    return _clothingItems
        .where((item) => item.category == category)
        .toList();
  }

  // remove all clothing from SQLite and Provider
  Future<void> clearClothing() async {

    final db = await DatabaseService.instance.database;

    await db.delete('clothing');

    _clothingItems.clear();

    notifyListeners();
  }
}
