import 'package:flutter/material.dart';
import 'package:myapp/app/core/resources/res_colors.dart';

class DPButtonOutline extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final double? width;
  final double? height;
  final Color? color;
  final Color? borderColor;
  final double borderRadius;
  final bool disabled;

  const DPButtonOutline({
    super.key,
    required this.onPressed,
    required this.child,
    this.width,
    this.height = 52.0,
    this.color,
    this.borderColor,
    this.borderRadius = 8.0,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !disabled;
    return GestureDetector(
      onTap: isEnabled ? onPressed : null,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            width: 2,
            color: borderColor ?? ResColors().gray_350,
          ),
          color: color,
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
