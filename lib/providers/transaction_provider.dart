import 'package:flutter/foundation.dart';
import '../features/transactions/data/transaction_model.dart';
import '../features/transactions/data/transaction_repository.dart';

class TransactionProvider extends ChangeNotifier {
  final _repo = TransactionRepository();
  List<TxModel> _items = [];
  bool _loading = true;

  List<TxModel> get items => _items;
  bool get loading => _loading;

  double get totalIncome => _items
      .where((t) => t.type == TxType.income)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense => _items
      .where((t) => t.type == TxType.expense)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpense;

  Future<void> load() async {
    _loading = true;
    notifyListeners();
    _items = await _repo.getAll();
    _loading = false;
    notifyListeners();
  }

  Future<void> add(TxModel tx) async {
    await _repo.insert(tx);
    await load();
  }

  Future<void> remove(int id) async {
    await _repo.delete(id);
    await load();
  }
}