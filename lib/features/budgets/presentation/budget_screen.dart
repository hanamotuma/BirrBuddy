import 'package:material_ui/material_ui.dart';
import '../../../core/app_theme.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('PennyWise Budget', style: TextStyle(color: AppColors.forest, fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.cream,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
              child: Column(
                children: [
                  SizedBox(
                    height: 200,
                    child: CustomPaint(size: const Size(180, 180), painter: _DonutPainter()),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _legend(AppColors.gold, 'School fees'),
                      _legend(AppColors.forest, 'Food'),
                      _legend(AppColors.blue, 'Car'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _budgetCard('School fees', 'Academics session school fees', 350.00, AppColors.gold),
            const SizedBox(height: 16),
            _budgetCard('Food', 'Food expenses on vacation', 500.00, AppColors.forest),
          ],
        ),
      ),
    );
  }

  Widget _legend(Color color, String text) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 11)),
      ],
    );
  }

  Widget _budgetCard(String title, String subtitle, double amount, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: AppColors.forest, fontSize: 18, fontWeight: FontWeight.bold)),
              Text('\$${amount.toStringAsFixed(2)}', style: const TextStyle(color: AppColors.forest, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(color: AppColors.forest.withValues(alpha: 0.8), fontSize: 12)),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = 30;

    paint.color = Colors.grey.shade200;
    canvas.drawCircle(center, radius - 15, paint);

    final rect = Rect.fromCircle(center: center, radius: radius - 15);
    paint.color = AppColors.gold;
    canvas.drawArc(rect, -1.57, 2.2, false, paint);
    paint.color = AppColors.forest;
    canvas.drawArc(rect, 0.63, 3.14, false, paint);
    paint.color = AppColors.blue;
    canvas.drawArc(rect, 3.77, 0.94, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}