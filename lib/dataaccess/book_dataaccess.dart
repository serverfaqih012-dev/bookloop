import 'package:bookloop/provider/database_provider.dart';
import 'package:bookloop/model/book_models.dart';
import 'package:sqflite/sqflite.dart';

class BookDataAccess {
  final DatabaseProvider _dbProvider = DatabaseProvider();

  Future<List<BookItem>> getAll() async {
    final Database db = await _dbProvider.database;
    final List<Map<String, dynamic>> maps = await db.query('BookItem');
    return maps.map((map) => BookItem.fromMap(map)).toList();
  }

  Future<int> insert(BookItem item) async {
    final Database db = await _dbProvider.database;
    return await db.insert('BookItem', item.toMap());
  }

  Future<int> updateStatus(int id, String status) async {
    final Database db = await _dbProvider.database;
    return await db.update(
      'BookItem',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> delete(int id) async {
    final Database db = await _dbProvider.database;
    return await db.delete('BookItem', where: 'id = ?', whereArgs: [id]);
  }
}
