import 'package:flutter/material.dart';
import 'package:loan_against_security/features/loan_against_securities/data/models/footer_link_item.dart';
import '../../../../../../core/constants/breakpoints.dart'; // ← added
import 'footer/footer_link.dart';
import 'footer/footer_separator.dart';

class AppFooter extends StatelessWidget {
  final List<FooterLinkItem> links;
  final String copyrightText;
  final String separator;
  final Color backgroundColor;
  final Color borderColor;
  final double fontSize;
  final EdgeInsetsGeometry padding;

  const AppFooter({
    super.key,
    required this.links,
    required this.copyrightText,
    this.separator = '>>',
    this.backgroundColor = Colors.white,
    this.borderColor = const Color(0xFFE0E0E0),
    this.fontSize = 16,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width; // ← added
    final isMobile = AppBreakpoints.isMobile(width); // ← added

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      padding: isMobile
          ? const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ) // ← mobile padding
          : padding,
      child: isMobile
          ? Column(
              // ← stacked on mobile
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: _buildLinks(
                    fontSize - 2,
                  ), // ← smaller font on mobile
                ),
                const SizedBox(height: 6),
                Text(
                  copyrightText,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: fontSize - 2,
                    color: const Color(0xFFB3B3CC),
                  ), // ← unchanged
                ),
              ],
            )
          : Row(
              // ← side by side on desktop/tablet
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: _buildLinks(fontSize),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  copyrightText,
                  style: TextStyle(
                    fontSize: fontSize,
                    color: const Color(0xFFB3B3CC),
                  ), // ← unchanged
                ),
              ],
            ),
    );
  }

  List<Widget> _buildLinks(double fs) {
    final List<Widget> items = [];
    for (int i = 0; i < links.length; i++) {
      items.add(
        FooterLink(label: links[i].label, onTap: links[i].onTap, fontSize: fs),
      );
      if (i < links.length - 1) {
        items.add(FooterSeparator(text: separator, fontSize: fs));
      }
    }
    return items;
  }
}
