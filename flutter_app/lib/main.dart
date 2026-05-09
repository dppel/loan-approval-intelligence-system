import 'package:flutter/material.dart';
import 'package:flutter_app/screens/loan_dashboard_screen.dart';

void main() {
  runApp(const LoanApprovalApp());
}

class LoanApprovalApp extends StatelessWidget {
  const LoanApprovalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Loan Approval Intelligence',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F9FC),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
          filled: true,
          fillColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const LoanDashboardScreen(),
    );
  }
}
