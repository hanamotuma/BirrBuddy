import '../../../data/database_helper.dart';
import 'transaction_model.dart';

class TransactionRepository {
  final _dbHelper = DatabaseHelper.instance;

  Future<List<TxModel>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('transactions', orderBy: 'transaction_date DESC');
    return rows.map(TxModel.fromMap).toList();
  }

  Future<int> insert(TxModel tx) async {
    final db = await _dbHelper.database;
    return db.insert('transactions', tx.toMap()..remove('id'));
  }

  Future<void> delete(int id) async {
    final db = await _dbHelper.database;
    await db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }
}