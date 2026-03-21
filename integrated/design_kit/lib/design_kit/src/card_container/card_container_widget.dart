import 'package:flutter/material.dart';
import 'card_container_widget_info.dart';

class CardContainerWidget extends StatelessWidget {
  final CardContainerWidgetInfo? cardContainerWidgetInfo;

  const CardContainerWidget({super.key, this.cardContainerWidgetInfo});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: cardContainerWidgetInfo?.width,
      margin: cardContainerWidgetInfo?.margin,
      padding: cardContainerWidgetInfo?.padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardContainerWidgetInfo?.backgroundColor ?? Colors.white,
        borderRadius: BorderRadius.circular(
            cardContainerWidgetInfo?.borderRadius ?? 12),
        boxShadow: const [
          BoxShadow(
            blurRadius: 5,
            color: Colors.black12,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: cardContainerWidgetInfo?.child,
    );
  }
}