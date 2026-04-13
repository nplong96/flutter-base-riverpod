import 'package:flutter/material.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:myapp/app/core/resources/res_text_styles.dart';
import 'package:myapp/app/core/extensions/double_size.dart';
import 'package:myapp/gen/assets.gen.dart';

class GradientTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final bool password;
  final bool clearable;
  final bool autoFocus;
  final TextInputType keyboardType;
  final TextStyle? textStyle;
  final double? borderRadius;
  final Color? focusBorderColor;
  final Color? borderColor;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final EdgeInsets scrollPadding;

  final String errorText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const GradientTextField({
    super.key,
    this.controller,
    this.hintText,
    this.password = false,
    this.clearable = false,
    this.autoFocus = false,
    this.borderRadius,
    this.borderColor,
    this.focusBorderColor,
    this.textStyle,
    this.keyboardType = TextInputType.text,
    this.scrollPadding = const EdgeInsets.all(20),
    this.maxLines = 1,
    this.minLines = 1,
    this.errorText = '',
    this.onChanged,
    this.onSubmitted,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLength,
  });

  @override
  State<GradientTextField> createState() => _GradientTextFieldState();
}

class _GradientTextFieldState extends State<GradientTextField> {
  late bool obscureText;
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    obscureText = widget.password;
    _controller = widget.controller ?? TextEditingController();

    _focusNode.addListener(() {
      if (mounted) {
        setState(() => _isFocused = _focusNode.hasFocus);
      }
    });

    _controller.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _togglePassword() {
    setState(() => obscureText = !obscureText);
  }

  void _handleChanged(String value) {
    final length = widget.maxLength;
    if (length != null && value.length > length) {
      final text = value.substring(0, length);
      _controller.text = text;
      _controller.selection = TextSelection.collapsed(offset: text.length);
      widget.onChanged?.call(text);
    } else {
      widget.onChanged?.call(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget? suffixIcon;
    final isError = widget.errorText.isNotEmpty;
    // final borderColor = isError
    //     ? ResColors().red_500
    //     : (_isFocused
    //           ? (widget.focusBorderColor ?? ResColors().yellow_500)
    //           : (widget.borderColor ?? ResColors().yellow_500));

    if (widget.suffixIcon != null) {
      suffixIcon = widget.suffixIcon;
    } else if (widget.password) {
      suffixIcon = InkWell(
        onTap: _togglePassword,
        child: obscureText
            ? Assets.icons.icVisibilityOff.svg(
                width: DoubleSize.s24,
                height: DoubleSize.s24,
              )
            : Assets.icons.icVisibility.svg(
                width: DoubleSize.s24,
                height: DoubleSize.s24,
              ),
      );
    } else if (isError && !_isFocused) {
      suffixIcon = Icon(Icons.error_outline, color: ResColors().red_500);
    }

    return GestureDetector(
      onTap: () {
        if (!_focusNode.hasFocus) {
          _focusNode.requestFocus();
        }
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: ResColors().white.withValues(alpha: 0.5),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(
            widget.borderRadius ?? DoubleSize.s10,
          ),
          boxShadow: [
            BoxShadow(
              color: ResColors().yellow_200.withValues(alpha: 0.25),
              blurRadius: 4,
              spreadRadius: 2,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: ResColors().yellow_soft_1, width: 3),
            borderRadius: BorderRadius.circular(
              widget.borderRadius ?? DoubleSize.s10,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: ResColors().white,
              gradient: LinearGradient(
                colors: [
                  ResColors().yellow,
                  ResColors().yellow.withValues(alpha: 0.5),
                  ResColors().white,
                ],
                begin: AlignmentGeometry.topCenter,
                end: AlignmentGeometry.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(
                widget.borderRadius ?? DoubleSize.s8,
              ),
            ),
            padding: EdgeInsets.all(1.5),
            child: Container(
              decoration: BoxDecoration(
                color: ResColors().white,
                borderRadius: BorderRadius.circular(
                  widget.borderRadius ?? DoubleSize.s6,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: HPaddingSize.w18,
                  vertical: VDoubleSize.h12,
                ),
                child: TextField(
                  scrollPadding: widget.scrollPadding,
                  minLines: widget.minLines,
                  maxLines: widget.maxLines,
                  focusNode: _focusNode,
                  autofocus: widget.autoFocus,
                  controller: _controller,
                  obscureText: obscureText,
                  keyboardType: widget.keyboardType,
                  cursorColor: ResColors().primary_400,
                  onChanged: _handleChanged,
                  onSubmitted: widget.onSubmitted,
                  textAlignVertical: TextAlignVertical.center,
                  style:
                      widget.textStyle ??
                      ResTextStyles().s16w400.copyWith(
                        color: ResColors().gray_700,
                      ),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: widget.hintText,
                    hintStyle: ResTextStyles().s14w400.copyWith(
                      color: ResColors().gray_500,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    prefixIcon: widget.prefixIcon,
                    suffixIcon: suffixIcon,
                    prefixIconConstraints: BoxConstraints(
                      maxWidth: HDoubleSize.w24,
                    ),
                    suffixIconConstraints: BoxConstraints(
                      maxWidth: HDoubleSize.w24,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
