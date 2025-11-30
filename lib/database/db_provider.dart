import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBProvider {
  DBProvider._();

  static final DBProvider db = DBProvider._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'gravity_calculator.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Calculations (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        mass REAL,
        radius REAL,
        gravity REAL,
        date TEXT
      )
    ''');
  }

  Future<void> addCalculation(Map<String, dynamic> calculation) async {
    final db = await database;
    await db.insert('Calculations', calculation);
  }

  Future<List<Map<String, dynamic>>> getAllCalculations() async {
    final db = await database;
    final List<Map<String, dynamic>> data = await db.query('Calculations');
    return data;
  }
}