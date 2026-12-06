import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../core/app_theme.dart';
import '../../../providers/transaction_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionProvider>();
    final fmt = NumberFormat.currency(locale: 'en_US', symbol: 'ETB ', decimalDigits: 2);

    if (provider.loading) {
      return const Scaffold(backgroundColor: AppColors.forest, body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: AppColors.forest,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Good morning', style: TextStyle(color: Colors.white70)),
              const Text('Mike Ander 👋', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              Text('My Wallet', style: TextStyle(color: Colors.white.withValues(alpha: 0.7))),
              Text(fmt.format(provider.balance), style: const TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              Row(
                children: [
                  _summaryCard('Income', provider.totalIncome, AppColors.gold),
                  const SizedBox(width: 16),
                  _summaryCard('Spendings', provider.totalExpense, AppColors.cream),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(24)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Transactions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    if (provider.items.isEmpty)
                      const Center(child: Text('No transactions yet.'))
                    else
                      ...provider.items.take(5).map((tx) => ListTile(
                            leading: Icon(tx.type.name == 'income' ? Icons.arrow_upward : Icons.arrow_downward),
                            title: Text(tx.description.isEmpty ? tx.category : tx.description),
                            trailing: Text(fmt.format(tx.amount), style: const TextStyle(fontWeight: FontWeight.bold)),
                          )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryCard(String title, double amount, Color color) {
    final fmt = NumberFormat.currency(locale: 'en_US', symbol: 'ETB ', decimalDigits: 2);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: AppColors.forest)),
            Text(fmt.format(amount), style: const TextStyle(color: AppColors.forest, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(height: 30, color: AppColors.forest.withValues(alpha: 0.1)),
          ],
        ),
      ),
    );
  }
}