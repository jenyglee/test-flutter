import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/chat_message.dart';

class ChatDatabaseHelper {
  static final ChatDatabaseHelper instance = ChatDatabaseHelper._init();
  static Database? _database;

  ChatDatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('chat_messages.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'TEXT PRIMARY KEY';
    const textType = 'TEXT NOT NULL';
    const boolType = 'INTEGER NOT NULL';
    const intType = 'INTEGER NOT NULL';

    await db.execute('''
      CREATE TABLE chat_messages (
        id $idType,
        text $textType,
        isUser $boolType,
        timestamp $intType
      )
    ''');
  }

  Future<ChatMessage> insert(ChatMessage message) async {
    final db = await instance.database;
    await db.insert(
      'chat_messages',
      {
        'id': message.id,
        'text': message.text,
        'isUser': message.isUser ? 1 : 0,
        'timestamp': message.timestamp.millisecondsSinceEpoch,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return message;
  }

  Future<List<ChatMessage>> getAllMessages() async {
    final db = await instance.database;
    final result = await db.query(
      'chat_messages',
      orderBy: 'timestamp ASC',
    );

    return result.map((json) => ChatMessage(
      id: json['id'] as String,
      text: json['text'] as String,
      isUser: (json['isUser'] as int) == 1,
      timestamp: DateTime.fromMillisecondsSinceEpoch(json['timestamp'] as int),
    )).toList();
  }

  Future<int> update(ChatMessage message) async {
    final db = await instance.database;
    return await db.update(
      'chat_messages',
      {
        'id': message.id,
        'text': message.text,
        'isUser': message.isUser ? 1 : 0,
        'timestamp': message.timestamp.millisecondsSinceEpoch,
      },
      where: 'id = ?',
      whereArgs: [message.id],
    );
  }

  Future<int> deleteMessage(String id) async {
    final db = await instance.database;
    return await db.delete(
      'chat_messages',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteAllMessages() async {
    final db = await instance.database;
    return await db.delete('chat_messages');
  }

  Future<void> close() async {
    final db = await instance.database;
    await db.close();
  }
}