import 'package:flutter/material.dart';

class FooterLinkItem {
  final String label;
  final VoidCallback onTap;

  const FooterLinkItem({required this.label, required this.onTap});
}