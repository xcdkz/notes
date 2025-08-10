import 'package:notepad/models/note.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final _databaseName = "notes.db";
  static final _databaseVersion = 1;

  //singleton pattern
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        last_modified TEXT NOT NULL,
        is_starred BOOLEAN DEFAULT 0,
        folder_id INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE folders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        parent_id INTEGER DEFAULT 0
      )
    ''');
  }

  Future<int> insertNote(Note note) async {
    Database db = await instance.database;
    note.lastModified = DateTime.now();
    return await db.insert('notes', note.toMap());
  }

  Future<List<Note>> getNotes({int folderId = 0}) async {
    Database db = await instance.database;
    List<Map> maps = await db.query(
      'notes',
      where: 'folder_id = ?',
      whereArgs: [folderId],
      orderBy: 'last_modified DESC',
    );
    return maps
        .map((map) => Note.fromMap(map as Map<String, dynamic>))
        .toList();
  }

  Future<int> updateNote(Note note) async {
    Database db = await instance.database;
    note.lastModified = DateTime.now();
    return await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> deleteNote(int id) async {
    Database db = await instance.database;
    return await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}
