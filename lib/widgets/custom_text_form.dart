import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable
class CustomTextFormField extends StatelessWidget {
  CustomTextFormField(
      {super.key,
      this.hintText,
      this.text,
      this.enabled,
      this.borderRadius,
      this.sizeText,
      this.weightText,
      this.focusNode,
      this.fillColor,
      this.decoration,
      this.secure,
      this.padding,
      this.suffixIcon,
      this.hintColor,
      this.validator,
      this.textDirection,
      this.controller,
      this.textInputAction,
      this.keyboardType,
      this.prefixIcon,
      this.borderColor,
      this.maxLines,
      this.colorText,
      this.inputFormatters});
  String? text;
  String? hintText;
  Color? colorText;
  Widget? prefixIcon;
  Widget? suffixIcon;
  Color? borderColor;
  Color? fillColor;
  final FocusNode? focusNode;
  Color? hintColor;
  double? borderRadius;
  FontWeight? weightText;
  double? sizeText;
  bool? enabled;
  var secure;
  TextInputAction? textInputAction;
  String? Function(String?)? validator;
  TextDirection? textDirection;
  EdgeInsetsGeometry? padding;
  Decoration? decoration;
  TextInputType? keyboardType;
  List<TextInputFormatter>? inputFormatters;
  TextEditingController? controller;
  int? maxLines;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (text != null)
            Column(
              children: [
                CustomText(
                    text: text,
                    color: colorText ?? Colors.black,
                    fontSize: sizeText ?? 16.sp,
                    fontWeight: weightText ?? FontWeight.w500),
                SizedBox(height: 7.h)
              ],
            ),
          TextFormField(
            enabled: enabled ?? true,
            controller: controller,
            textAlign: textDirection == TextDirection.ltr
                ? TextAlign.left
                : TextAlign.right,
            textInputAction: textInputAction,
            validator: validator,
            maxLines: maxLines ?? 1,
            obscureText: secure ?? false,
            onTapOutside: (event) {
              FocusScope.of(context).unfocus();
            },
            style: GoogleFonts.cairo(
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: Colors.black),
            keyboardType: keyboardType ?? TextInputType.text,
            inputFormatters: inputFormatters ?? [],
            decoration: InputDecoration(
                hintText: hintText ?? "",
                errorMaxLines: 2,
                alignLabelWithHint: true,
                hintStyle: GoogleFonts.roboto(
                    color: hintColor ?? ColorManager.brawnColor,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w400),
                prefixIcon: prefixIcon != null
                    ? Padding(
                        padding:
                            EdgeInsetsDirectional.only(start: 10.w, end: 0.w),
                        child: prefixIcon)
                    : null,
                suffixIcon: suffixIcon,
                suffixIconConstraints:
                    const BoxConstraints(minWidth: 0, minHeight: 0),
                prefixIconConstraints:
                    const BoxConstraints(minWidth: 0, minHeight: 0),
                suffixIconColor: ColorManager.brawnColor,
                prefixIconColor: ColorManager.brawnColor,
                filled: true,
                fillColor: fillColor ?? const Color(0xFFFEF6ED),
                focusColor: const Color(0xFFD9D2CA),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 15.r),
                    borderSide: BorderSide(
                        color: borderColor ?? const Color(0xFFF2F2F2),
                        width: 1.5.w)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 15.r),
                    borderSide: BorderSide(
                        color: borderColor ?? const Color(0xFFF2F2F2),
                        width: 1.5.w)),
                disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 15.r),
                    borderSide: BorderSide(
                        color: borderColor ?? const Color(0xFFF2F2F2),
                        width: 1.5.w)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius ?? 15.r),
                    borderSide: BorderSide(
                        color: borderColor ?? const Color(0xFFF2F2F2),
                        width: 1.5.w))),
          ),
        ],
      ),
    );
  }
}
