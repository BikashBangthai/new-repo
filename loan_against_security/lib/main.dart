import 'package:flutter/material.dart';
import 'features/loan_against_securities/presentaion/pages/loan_login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LoanLoginPage(), // ← directly use LoanLoginPage
    );
  }
}
