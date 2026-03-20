import 'package:flutter/material.dart';
import 'card_info.dart';

class CustomCard extends StatelessWidget {
  final CardInfo? info;

  const CustomCard({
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
        borderRadius: info?.borderRadius,  // ← cast added
        border: info?.border,
        boxShadow: info?.boxShadow,
      ),
      child: _buildContent(),
    );
  }

  Widget? _buildContent() {
    if (info?.child != null) {
      return info?.child;
    }

    if (info?.steps != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (info?.title != null) info?.title ?? const SizedBox(),
          SizedBox(height: info?.spacing),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: info!.steps!.map((step) {
                return Padding(
                  padding: EdgeInsets.only(
                    right: info?.stepSpacing ?? 0,
                  ),
                  child: _buildStep(step),
                );
              }).toList(),
            ),
          ),
        ],
      );
    }

    return const SizedBox();
  }

  Widget _buildStep(StepData step) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: info?.iconSize,
          height: info?.iconSize,
          decoration: info?.iconDecoration,
          child: Center(child: step.icon),
        ),
        const SizedBox(height: 8),
        if (step.title != null) step.title ?? const SizedBox(),
        if (step.subtitle != null) step.subtitle ?? const SizedBox(),
      ],
    );
  }
}