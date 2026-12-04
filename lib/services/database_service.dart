
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/clothing_model.dart';
import '../models/outfit_model.dart';
import '../models/planner_model.dart';


class DatabaseService {

  // ==========================================
  // DATABASE INSTANCE
  // ==========================================

  // Singleton instance.
  static final DatabaseService instance =
      DatabaseService._internal();

  // Private constructor.
  DatabaseService._internal();

  // Database reference.
  static Database? _database;

  // Get database instance.
  Future<Database> get database async {

    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();

    return _database!;
  }

  // ==========================================
  // INITIALISE DATABASE
  // ==========================================

  Future<Database> _initDatabase() async {

    // Get database storage location.
    final databasePath = await getDatabasesPath();

    // Create database file path.
    final path = join(
      databasePath,
      'outfitly.db',
    );

    // Open or create database.
    return await openDatabase(
      path,

      version: 1,

      // Enable foreign key relationships.
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },

      // Create tables when database is first opened.
      onCreate: _createDatabase,
    );
  }

  // ==========================================
  // CREATE DATABASE TABLES
  // ==========================================

  Future<void> _createDatabase(
    Database db,
    int version,
  ) async {

    // TABLE 1: Clothing.
    await db.execute('''
      CREATE TABLE clothing (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        category TEXT NOT NULL,
        colour TEXT NOT NULL,
        style TEXT NOT NULL,
        imagePath TEXT,
        isFavourite INTEGER NOT NULL DEFAULT 0
      )
    ''');

    // TABLE 2: Outfits.
    await db.execute('''
      CREATE TABLE outfits (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        isFavourite INTEGER NOT NULL DEFAULT 0
      )
    ''');

    // TABLE 3: Outfit items.
    // Connects clothing items to their outfits.
    await db.execute('''
      CREATE TABLE outfit_items (
        outfitId TEXT NOT NULL,
        category TEXT NOT NULL,
        clothingId TEXT NOT NULL,

        PRIMARY KEY (outfitId, category),

        FOREIGN KEY (outfitId)
          REFERENCES outfits(id)
          ON DELETE CASCADE,

        FOREIGN KEY (clothingId)
          REFERENCES clothing(id)
          ON DELETE CASCADE
      )
    ''');

    // TABLE 4: Planner.
    await db.execute('''
      CREATE TABLE planner (
        id TEXT PRIMARY KEY,
        outfitId TEXT NOT NULL,
        scheduledDate TEXT NOT NULL,

        FOREIGN KEY (outfitId)
          REFERENCES outfits(id)
          ON DELETE CASCADE
      )
    ''');
  }

  // ==========================================
  // CLOTHING CRUD OPERATIONS
  // ==========================================

  // CREATE: Insert new clothing.
  Future<void> insertClothing(
    ClothingModel clothing,
  ) async {

    final db = await database;

    await db.insert(
      'clothing',
      {
        'id': clothing.id,
        'name': clothing.name,
        'category': clothing.category,
        'colour': clothing.colour,
        'style': clothing.style,
        'imagePath': clothing.imagePath,
        'isFavourite': clothing.isFavourite ? 1 : 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ: Retrieve all clothing.
  Future<List<ClothingModel>> getAllClothing() async {

    final db = await database;

    final results = await db.query('clothing');

    return results.map((item) {

      return ClothingModel(
        id: item['id'] as String,
        name: item['name'] as String,
        category: item['category'] as String,
        colour: item['colour'] as String,
        style: item['style'] as String,
        imagePath: item['imagePath'] as String?,
        isFavourite: item['isFavourite'] == 1,
      );

    }).toList();
  }

  // UPDATE: Modify existing clothing.
  Future<void> updateClothing(
    ClothingModel clothing,
  ) async {

    final db = await database;

    await db.update(
      'clothing',
      {
        'name': clothing.name,
        'category': clothing.category,
        'colour': clothing.colour,
        'style': clothing.style,
        'imagePath': clothing.imagePath,
        'isFavourite': clothing.isFavourite ? 1 : 0,
      },
      where: 'id = ?',
      whereArgs: [clothing.id],
    );
  }

  // DELETE: Remove clothing.
  Future<void> deleteClothing(String id) async {

    final db = await database;

    await db.delete(
      'clothing',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ==========================================
  // OUTFIT CRUD OPERATIONS
  // ==========================================

  // CREATE: Save outfit and clothing relationships.
  Future<void> insertOutfit(
    OutfitModel outfit,
  ) async {

    final db = await database;

    await db.transaction((txn) async {

      // Save outfit information.
      await txn.insert(
        'outfits',
        {
          'id': outfit.id,
          'name': outfit.name,
          'createdAt': outfit.createdAt.toIso8601String(),
          'isFavourite': outfit.isFavourite ? 1 : 0,
        },
      );

      // Save clothing relationships.
      for (final entry in outfit.clothingIds.entries) {

        await txn.insert(
          'outfit_items',
          {
            'outfitId': outfit.id,
            'category': entry.key,
            'clothingId': entry.value,
          },
        );
      }
    });
  }

  // READ: Retrieve all saved outfits.
  Future<List<OutfitModel>> getAllOutfits() async {

    final db = await database;

    final outfits = await db.query('outfits');

    final List<OutfitModel> result = [];

    for (final outfit in outfits) {

      // Retrieve clothing relationships.
      final items = await db.query(
        'outfit_items',
        where: 'outfitId = ?',
        whereArgs: [outfit['id']],
      );

      // Rebuild clothing ID map.
      final Map<String, String> clothingIds = {};

      for (final item in items) {

        clothingIds[item['category'] as String] =
            item['clothingId'] as String;
      }

      // Reconstruct OutfitModel.
      result.add(
        OutfitModel(
          id: outfit['id'] as String,
          name: outfit['name'] as String,
          clothingIds: clothingIds,
          createdAt: DateTime.parse(
            outfit['createdAt'] as String,
          ),
          isFavourite: outfit['isFavourite'] == 1,
        ),
      );
    }

    return result;
  }

  // UPDATE: Modify existing outfit.
  Future<void> updateOutfit(
    OutfitModel outfit,
  ) async {

    final db = await database;

    await db.transaction((txn) async {

      // Update outfit information.
      await txn.update(
        'outfits',
        {
          'name': outfit.name,
          'createdAt': outfit.createdAt.toIso8601String(),
          'isFavourite': outfit.isFavourite ? 1 : 0,
        },
        where: 'id = ?',
        whereArgs: [outfit.id],
      );

      // Remove previous clothing relationships.
      await txn.delete(
        'outfit_items',
        where: 'outfitId = ?',
        whereArgs: [outfit.id],
      );

      // Insert updated clothing relationships.
      for (final entry in outfit.clothingIds.entries) {

        await txn.insert(
          'outfit_items',
          {
            'outfitId': outfit.id,
            'category': entry.key,
            'clothingId': entry.value,
          },
        );
      }
    });
  }

  // DELETE: Remove an outfit.
  Future<void> deleteOutfit(String id) async {

    final db = await database;

    await db.delete(
      'outfits',
      where: 'id = ?',
      whereArgs: [id],
    );
  }


  // ==========================================
  // PLANNER CRUD OPERATIONS
  // ==========================================

  // CREATE: Save a scheduled outfit.
  Future<void> insertPlan(PlannerModel plan) async {

    final db = await database;

    await db.insert(
      'planner',
      {
        'id': plan.id,
        'outfitId': plan.outfitId,
        'scheduledDate': plan.scheduledDate.toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ: Retrieve all scheduled outfits.
  Future<List<PlannerModel>> getAllPlans() async {

    final db = await database;

    final results = await db.query('planner');

    return results.map((item) {

      return PlannerModel(
        id: item['id'] as String,
        outfitId: item['outfitId'] as String,
        scheduledDate: DateTime.parse(
          item['scheduledDate'] as String,
        ),
      );

    }).toList();
  }

  // DELETE: Remove a scheduled outfit.
  Future<void> deletePlan(String id) async {

    final db = await database;

    await db.delete(
      'planner',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE ALL: Clear scheduled outfits.
  Future<void> clearPlans() async {

    final db = await database;

    await db.delete('planner');
  }


} // End of DatabaseService
