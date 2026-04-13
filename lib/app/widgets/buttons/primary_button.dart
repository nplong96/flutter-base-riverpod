import 'package:flutter/material.dart';
import 'package:myapp/app/core/extensions/double_size.dart';

class PrimaryButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final double? width;
  final double? height;
  final double borderRadius;
  final bool disabled;
  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.width,
    this.height,
    this.borderRadius = 8.0,
    this.disabled = false,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: disabled ? null : onPressed,
      child: SizedBox(
        width: width ?? MediaQuery.of(context).size.width,
        height: height ?? VDoubleSize.h52,
        child: disabled
            ? _buildDisabledButton(context)
            : _buildActiveButton(context),
      ),
    );
  }

  Widget _buildActiveButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFFAC215).withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(DoubleSize.s8),
      ),
      padding: EdgeInsetsDirectional.all(3),
      alignment: Alignment.center,
      child: Container(
        padding: EdgeInsetsDirectional.all(HPaddingSize.w2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(DoubleSize.s8),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFAC215),
              Color(0xFFFAC215),
              Color(0xFFFAC215),
              Color(0xFFFFFFFF),
              Color(0xFFFFFFFF),
            ],
          ),
        ),
        alignment: Alignment.center,
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsetsDirectional.all(HDoubleSize.w4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(DoubleSize.s4),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFFFC562),
                Color(0xFFFAC215),
                Color(0xFFFAC215),
                Color(0xFFFFC562),
              ],
              stops: [0, 0.5, 1, 0],
            ),
            boxShadow: const [
              BoxShadow(
                color: const Color(0x33F7AA26),
                offset: Offset.zero,
                blurRadius: 0,
                spreadRadius: 3,
              ),
              BoxShadow(
                color: const Color(0x3DFAC215),
                offset: const Offset(0, 4),
                blurRadius: 12,
                spreadRadius: 2,
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildDisabledButton(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(HPaddingSize.w2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DoubleSize.s8),
        border: Border.all(color: Color(0xFFEAEEF2), width: HDoubleSize.w2),
        color: Color(0xFFD0D7DE),
        boxShadow: const [
          BoxShadow(
            color: const Color(0x1A000000),
            offset: Offset(0, 1),
            blurRadius: 3,
            spreadRadius: 0,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}
