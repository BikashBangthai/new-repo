import 'package:flutter/material.dart';
import 'banner_info.dart';

class CustomBanner extends StatelessWidget {

  final BannerInfo? info;

  const CustomBanner({
    super.key,
    this.info,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width: info?.width,
      height: info?.height,
      margin: info?.margin,
      padding: info?.padding,
      alignment: info?.alignment,

      decoration: BoxDecoration(
        color: info?.backgroundColor,
        gradient: info?.gradient,
        borderRadius: info?.borderRadius,
        shape: info?.shape ?? BoxShape.rectangle,
        border: info?.border,
        boxShadow: info?.boxShadow,
      ),

      child: Row(
        children: [

          /// LEADING WIDGET
          if (info?.leading != null)
            info!.leading!,

          if (info?.spacing != null)
            SizedBox(width: info?.spacing),

          /// TEXT CONTENT
          if (info?.textSpans != null)
            Expanded(
              child: RichText(
                text: TextSpan(
                  children: info?.textSpans,
                ),
              ),
            ),

          if (info?.spacing != null)
            SizedBox(width: info?.spacing),

          /// TRAILING WIDGET
          if (info?.trailing != null)
            info!.trailing!,
        ],
      ),
    );
  }
}