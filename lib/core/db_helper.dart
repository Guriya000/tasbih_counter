import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:tasbih/core/tasbih_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  // ✅ Database initialize karna
  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, "tasbih.db");

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> initDb() async {
    _db ??= await _initDb();
  }

  // ✅ Table create
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tasbih(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        count INTEGER NOT NULL
      )
    ''');
  }

  // ✅ Insert Tasbih
  Future<int> insertTasbih(Tasbih tasbih) async {
    final dbClient = await db;
    return await dbClient.insert('tasbih', tasbih.toMap());
  }

  // ✅ Get All Tasbih
  Future<List<Tasbih>> getTasbihList() async {
    final dbClient = await db;
    final maps = await dbClient.query('tasbih', orderBy: "id DESC");

    return maps.map((map) => Tasbih.fromMap(map)).toList();
  }

  // ✅ Update Tasbih
  Future<int> updateTasbih(Tasbih tasbih) async {
    final dbClient = await db;
    return await dbClient.update(
      'tasbih',
      tasbih.toMap(),
      where: "id = ?",
      whereArgs: [tasbih.id],
    );
  }

  // ✅ Delete Tasbih
  Future<int> deleteTasbih(int id) async {
    final dbClient = await db;
    return await dbClient.delete('tasbih', where: "id = ?", whereArgs: [id]);
  }
}
