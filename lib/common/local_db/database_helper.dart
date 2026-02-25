import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._instance();
  static Database? _db;

  DatabaseHelper._instance();

  String popupTable = 'popup_table';
  String colId = 'id';
  String colDate = 'date';
  String colShown = 'shown';

  Future<Database?> get db async {
    if (_db == null) {
      _db = await _initDb();
    }
    return _db;
  }

  Future<Database> _initDb() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, 'popup.db');
    final popupDb = await openDatabase(path, version: 1, onCreate: _createDb);
    return popupDb;
  }

  void _createDb(Database db, int version) async {
    await db.execute(
      'CREATE TABLE $popupTable($colId INTEGER PRIMARY KEY AUTOINCREMENT, $colDate TEXT, $colShown INTEGER)',
    );
  }

  Future<int> insertPopupData(String date, int shown) async {
    Database? db = await this.db;
    final int result = await db!.insert(popupTable, {'date': date, 'shown': shown});
    return result;
  }

  Future<Map<String, dynamic>?> getPopupData(String date) async {
    Database? db = await this.db;
    final List<Map<String, dynamic>> result =
        await db!.query(popupTable, where: '$colDate = ?', whereArgs: [date]);
    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }

  Future<int> updatePopupData(String date, int shown) async {
    Database? db = await this.db;
    final int result = await db!.update(
      popupTable,
      {'shown': shown},
      where: '$colDate = ?',
      whereArgs: [date],
    );
    return result;
  }

  Future<void> deleteAllPopupData() async {
    final db = await this.db;
    await db?.delete('popup_table'); // 'popup_table'은 삭제할 테이블 이름입니다.
  }
}
