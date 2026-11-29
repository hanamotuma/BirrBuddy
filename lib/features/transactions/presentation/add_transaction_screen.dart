import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../core/app_theme.dart';
import '../../../providers/transaction_provider.dart';
import '../data/transaction_model.dart';

class AddTransactionScreen extends StatefulWidget {
  final TxType initialType;
  const AddTransactionScreen({super.key, this.initialType = TxType.expense});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  late TxType _type;
  String _category = 'Food';
  DateTime _date = DateTime.now();

  final incomeCats = ['Salary', 'Allowance', 'Freelance', 'Business', 'Gift', 'Other'];
  final expenseCats = ['Food', 'Transport', 'Education', 'Shopping', 'Bills', 'Health', 'Entertainment', 'Communication', 'Other'];

  @override
  void initState() {
    super.initState();
    _type = widget.initialType;
    _category = _type == TxType.income ? incomeCats.first : expenseCats.first;
  }

  List<String> get _cats => _type == TxType.income ? incomeCats : expenseCats;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final amount = double.parse(_amountCtrl.text);
    final tx = TxModel(
      type: _type,
      category: _category,
      amountMinor: (amount * 100).round(),
      description: _descCtrl.text.trim(),
      date: _date,
    );
    await context.read<TransactionProvider>().add(tx);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(_type == TxType.income ? 'Add Income' : 'Add Expense'),
        backgroundColor: AppColors.forest,
        foregroundColor: AppColors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SegmentedButton<TxType>(
                segments: const [
                  ButtonSegment(value: TxType.expense, label: Text('Expense'), icon: Icon(Icons.arrow_downward)),
                  ButtonSegment(value: TxType.income, label: Text('Income'), icon: Icon(Icons.arrow_upward)),
                ],
                selected: {_type},
                onSelectionChanged: (s) => setState(() {
                  _type = s.first;
                  _category = _cats.first;
                }),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _amountCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Amount (ETB)', prefixText: 'ETB '),
                validator: (v) => (v == null || double.tryParse(v) == null || double.parse(v) <= 0) ? 'Enter valid amount' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _category,
                items: _cats.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (v) => setState(() => _category = v!),
                decoration: const InputDecoration(labelText: 'Category'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.forest),
                  child: const Text('Save', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}