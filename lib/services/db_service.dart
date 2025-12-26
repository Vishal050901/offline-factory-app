import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBService {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'factory.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {


        await db.execute('''
        CREATE TABLE downtime(
          id TEXT PRIMARY KEY,
          machineId TEXT,
          reason TEXT,
          startTime TEXT,
          endTime TEXT,
          synced INTEGER
        )
        ''');


        await db.execute('''
        CREATE TABLE maintenance(
          id TEXT PRIMARY KEY,
          machineId TEXT,
          task TEXT,
          status TEXT,
          notes TEXT,
          synced INTEGER
        )
        ''');

        await db.execute('''
        CREATE TABLE alerts(
          id TEXT PRIMARY KEY,
          machineId TEXT,
          message TEXT,
          severity TEXT,
          status TEXT,
          actedBy TEXT,
          timestamp TEXT
        )
        ''');

      },
    );
  }
}
