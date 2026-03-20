import 'package:flutter/material.dart';
import 'footer_info.dart';

class CustomFooter extends StatelessWidget {
  final FooterInfo? info;

  const CustomFooter({
    super.key,
    this.info,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: info?.width,
      margin: info?.margin,
      padding: info?.padding,
      alignment: info?.alignment,
      decoration: BoxDecoration(
        color: info?.backgroundColor,
        gradient: info?.gradient,
        borderRadius: info?.borderRadius,
        border: info?.border,
        boxShadow: info?.boxShadow,
      ),
      child: Row(
        children: [

          /// LEFT ICON
          if (info?.leftIcon != null)
            Icon(
              info?.leftIcon,
              color: info?.iconColor,
              size: info?.iconSize,
            ),

          if (info?.spacing != null)
            SizedBox(width: info?.spacing),

          /// TEXT
          if (info?.textSpans != null)
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.white),
                  children: info?.textSpans,
                ),
              ),
            ),

          if (info?.spacing != null)
            SizedBox(width: info?.spacing),

          /// RIGHT ICON (CLOSE BUTTON)
          if (info?.rightIcon != null)
            GestureDetector(
              onTap: info?.onRightIconTap,
              child: Icon(
                info?.rightIcon,
                color: info?.iconColor,
                size: info?.iconSize,
              ),
            ),
        ],
      ),
    );
  }
}