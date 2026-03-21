// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'package:flutter/material.dart';
import 'features/loan_against_securities/presentaion/pages/loan_login_page.dart';
import 'features/loan_against_securities/presentaion/pages/whatsapp_chat_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Check if this tab was opened for the WhatsApp approval page
    final uri = Uri.parse(html.window.location.href);
    final token = uri.queryParameters['waToken'];
    final journeyId = uri.queryParameters['waJourneyId'];
    final userName = uri.queryParameters['waName'] ?? 'Customer';
    final customerId = uri.queryParameters['waCustomerId'] ?? '';
    final phone = uri.queryParameters['waPhone'] ?? '';

    final isWhatsappPage = token != null &&
        token.isNotEmpty &&
        journeyId != null &&
        journeyId.isNotEmpty;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isWhatsappPage
          ? WhatsappChatPage(
              sessionToken: '',
              journeyId: journeyId,
              userName: userName,
              customerId: customerId,
              phone: phone,
              identifyToken: token,
            )
          : const LoanLoginPage(),
    );
  }
}
