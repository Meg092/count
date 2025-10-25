import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'db_countdown_entity.dart';
import '../utils/background_helper.dart';

class DB extends GetxService {
  static Database? _database;

  Future<DB> init() async {
    await dbBase;
    return this;
  }

  Future<Database> get dbBase async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'countdown.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE backgrounds (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            background_data BLOB NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE app_settings (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            current_background_id INTEGER NOT NULL,
            updated_at TEXT NOT NULL,
            FOREIGN KEY (current_background_id) REFERENCES backgrounds (id)
          )
        ''');
        await db.execute('''
          CREATE TABLE countdown_events (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            type TEXT NOT NULL,
            title TEXT NOT NULL,
            event_time TEXT,
            start_time TEXT,
            end_time TEXT,
            display_unit TEXT NOT NULL,
            background_id INTEGER NOT NULL,
            created_at TEXT NOT NULL,
            updated_at TEXT NOT NULL,
            FOREIGN KEY (background_id) REFERENCES backgrounds (id)
          )
        ''');

        await _initBackgrounds(db);
      },
    );
  }

  Future<void> _initBackgrounds(Database db) async {
    final now = DateTime.now().toIso8601String();

    for (int i = 1; i <= 8; i++) {
      try {
        final backgroundData = await BackgroundHelper.loadAssetAsBytes(
          'assets/bg/$i.png',
        );
        await db.insert('backgrounds', {
          'background_data': backgroundData,
          'created_at': now,
        });
      } catch (e) {
        print('Failed to load background $i: $e');
      }
    }

    await db.insert('app_settings', {
      'current_background_id': 1,
      'updated_at': now,
    });
  }

  Future<List<CountdownEvent>> getEvents() async {
    try {
      final db = await dbBase;
      final List<Map<String, dynamic>> maps = await db.query(
        'countdown_events',
        orderBy: 'created_at DESC, id DESC',
      );
      return List.generate(maps.length, (i) {
        return CountdownEvent.fromMap(maps[i]);
      });
    } catch (e) {
      return [];
    }
  }

  Future<CountdownEvent?> getEventById(int id) async {
    try {
      final db = await dbBase;
      final List<Map<String, dynamic>> maps = await db.query(
        'countdown_events',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isNotEmpty) {
        return CountdownEvent.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<int?> insertEvent(CountdownEvent event) async {
    try {
      final db = await dbBase;
      return await db.insert('countdown_events', event.toMap());
    } catch (e) {
      return null;
    }
  }

  Future<bool> updateEvent(CountdownEvent event) async {
    try {
      final db = await dbBase;
      final count = await db.update(
        'countdown_events',
        event.toMap(),
        where: 'id = ?',
        whereArgs: [event.id],
      );
      return count > 0;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteEvent(int id) async {
    try {
      final db = await dbBase;
      final count = await db.delete(
        'countdown_events',
        where: 'id = ?',
        whereArgs: [id],
      );
      return count > 0;
    } catch (e) {
      return false;
    }
  }

  Future<bool> clearAllEvents() async {
    try {
      final db = await dbBase;
      await db.delete('countdown_events');
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<BackgroundInfo>> getBackgrounds() async {
    try {
      final db = await dbBase;
      final List<Map<String, dynamic>> maps = await db.query(
        'backgrounds',
        columns: ['id', 'created_at'],
        orderBy: 'id DESC',
      );
      return List.generate(maps.length, (i) {
        return BackgroundInfo.fromMap(maps[i]);
      });
    } catch (e) {
      print('Error getting backgrounds: $e');
      return [];
    }
  }

  Future<Background?> getBackgroundById(int id) async {
    try {
      final db = await dbBase;
      final List<Map<String, dynamic>> maps = await db.query(
        'backgrounds',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isNotEmpty) {
        return Background.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<int?> insertBackground(Background background) async {
    try {
      final db = await dbBase;
      return await db.insert('backgrounds', background.toMap());
    } catch (e) {
      return null;
    }
  }

  Future<bool> deleteBackground(int id) async {
    try {
      final db = await dbBase;
      final count = await db.delete(
        'backgrounds',
        where: 'id = ?',
        whereArgs: [id],
      );
      return count > 0;
    } catch (e) {
      return false;
    }
  }

  Future<Uint8List?> getBackgroundDataById(int backgroundId) async {
    try {
      final db = await dbBase;
      final List<Map<String, dynamic>> maps = await db.query(
        'backgrounds',
        where: 'id = ?',
        whereArgs: [backgroundId],
      );
      if (maps.isNotEmpty) {
        return maps.first['background_data'] as Uint8List;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<AppSettings?> getAppSettings() async {
    try {
      final db = await dbBase;
      final List<Map<String, dynamic>> maps = await db.query(
        'app_settings',
        limit: 1,
      );
      if (maps.isNotEmpty) {
        return AppSettings.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<bool> updateCurrentBackground(int backgroundId) async {
    try {
      final db = await dbBase;
      final settings = await getAppSettings();
      if (settings == null) {
        await db.insert('app_settings', {
          'current_background_id': backgroundId,
          'updated_at': DateTime.now().toIso8601String(),
        });
        return true;
      } else {
        final count = await db.update(
          'app_settings',
          {
            'current_background_id': backgroundId,
            'updated_at': DateTime.now().toIso8601String(),
          },
          where: 'id = ?',
          whereArgs: [settings.id],
        );
        return count > 0;
      }
    } catch (e) {
      return false;
    }
  }

  Future<int?> getCurrentBackgroundId() async {
    try {
      final settings = await getAppSettings();
      return settings?.currentBackgroundId;
    } catch (e) {
      return null;
    }
  }

  Future<Uint8List?> getCurrentBackgroundData() async {
    try {
      final backgroundId = await getCurrentBackgroundId();
      if (backgroundId != null) {
        return await getBackgroundDataById(backgroundId);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
