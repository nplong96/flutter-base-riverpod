// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:myapp/app/core/resources/res_text_styles.dart';

class DPTextFormField extends TextFormField {
  DPTextFormField({
    String? initValue,
    super.controller,
    super.readOnly,
    super.style,
    void Function(String)? onChange,
    super.onFieldSubmitted,
    String? hintText,
    TextInputType? keyboardType,
    bool isObscureText = false,
    Widget? iconSuffixIcon,
    Widget? iconPrefixIcon,
    Function? onActionSuffixIcon,
    super.focusNode,
    String? errorText,
    int? lengthLimiting = 256,
    TextInputAction? textInputAction,
    int? maxLines,
    int? minLines = 1,
    double? borderRadius,
    bool? expands,
    List<TextInputFormatter>? inputFormatters,
    TextAlign? textAlign,
    bool? isNotUseErrorMessage,
    bool isShowCounterText = false,
    Color? enabledBorderColor,
    Color? fillColor,
    key,
  }) : super(
         key: key,
         keyboardType: keyboardType ?? TextInputType.text,
         initialValue: initValue,
         cursorColor: ResColors().primary_400,
         obscureText: isObscureText,
         textInputAction: textInputAction ?? TextInputAction.done,
         expands: expands ?? false,
         textAlign: textAlign ?? TextAlign.start,
         decoration: InputDecoration(
           fillColor: fillColor ?? ResColors().white,
           hintText: hintText,
           errorText: errorText,
           counterText: isShowCounterText
               ? '${controller?.text.length}/$lengthLimiting'
               : null,
           counterStyle: ResTextStyles().s14w400.copyWith(
             color: ResColors().neutral_200,
           ),
           enabledBorder: OutlineInputBorder(
             borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 4)),
             borderSide: BorderSide(
               width: 1,
               color: enabledBorderColor ?? ResColors().neutral_200,
               style: BorderStyle.solid,
             ),
           ),
           focusedBorder: OutlineInputBorder(
             borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 4)),
             borderSide: BorderSide(
               width: 1,
               color: ResColors().primary_400,
               style: BorderStyle.solid,
             ),
           ),
           contentPadding: const EdgeInsets.all(12),
           errorStyle: ResTextStyles().s14w400.copyWith(
             color: ResColors().red_500,
             height: (isNotUseErrorMessage ?? false) ? -12 : 0,
           ),
           suffixIcon: iconSuffixIcon,
           prefixIcon: iconPrefixIcon,
           prefixIconConstraints: BoxConstraints(minWidth: 36, minHeight: 18),
         ),
         onChanged: onChange,
         inputFormatters: [
           ...?inputFormatters,
           LengthLimitingTextInputFormatter(lengthLimiting),
         ],
         minLines: expands == true ? null : minLines,
         maxLines: expands == true
             ? null
             : isObscureText == true
             ? 1
             : maxLines,
       );
}
