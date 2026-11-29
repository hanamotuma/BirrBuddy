enum TxType { income, expense }

class TxModel {
  final int? id;
  final TxType type;
  final String category;
  final int amountMinor;
  final String description;
  final DateTime date;

  TxModel({
    this.id,
    required this.type,
    required this.category,
    required this.amountMinor,
    required this.description,
    required this.date,
  });

  double get amount => amountMinor / 100.0;

  Map<String, dynamic> toMap() => {
        'id': id,
        'type': type.name,
        'category': category,
        'amount_minor': amountMinor,
        'description': description,
        'transaction_date': date.toIso8601String(),
      };

  factory TxModel.fromMap(Map<String, dynamic> m) => TxModel(
        id: m['id'] as int?,
        type: (m['type'] as String) == 'income' ? TxType.income : TxType.expense,
        category: m['category'] as String,
        amountMinor: m['amount_minor'] as int,
        description: (m['description'] as String?) ?? '',
        date: DateTime.parse(m['transaction_date'] as String),
      );
}
