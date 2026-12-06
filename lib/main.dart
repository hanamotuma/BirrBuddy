// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_theme.dart';
import 'routes/main_layout.dart';
import 'providers/transaction_provider.dart';

void main() {
  runApp(const BirrBuddyApp());
}

class BirrBuddyApp extends StatelessWidget {
  const BirrBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TransactionProvider()..load(),
      child: MaterialApp(
        title: 'BirrBuddy',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: const MainLayout(),
      ),
    );
  }
}