import 'package:material_ui/material_ui.dart';
import '../core/app_theme.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/budgets/presentation/budget_screen.dart';
import '../features/transactions/presentation/add_transaction_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _index = 0;
  final _screens = [const DashboardScreen(), const BudgetScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      floatingActionButton: _index == 0
          ? FloatingActionButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddTransactionScreen())),
              backgroundColor: AppColors.gold,
              child: const Icon(Icons.add, color: AppColors.forest),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.forest,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: 'Budget'),
        ],
      ),
    );
  }
}