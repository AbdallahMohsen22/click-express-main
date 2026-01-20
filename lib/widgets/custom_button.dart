import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/color_manager/color_manager.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      this.text,
      this.colorText,
      this.color,
      this.onTap,
      this.padding,
      this.margin,
      this.borderRadius,
      this.fontSize,
      this.width,
      this.vertical});
  final String? text;
  final Color? color;
  final Color? colorText;
  final double? width;
  final double? fontSize;
  final double? vertical;
  final double? borderRadius;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Container(
        width: width ?? 1.sw,
        margin: margin ?? EdgeInsets.zero,
        padding: padding ?? EdgeInsets.zero,
        decoration: BoxDecoration(
            border: Border.all(color: color ??ColorManager.blueColor, width: 1.w),
            borderRadius: BorderRadius.circular(borderRadius??20.r),
            color: color ?? ColorManager.blueColor),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: vertical ?? 16.h),
          child: Center(
              child: CustomText(
                  text: text ?? "الموافقة على الشروط والأحكام",
                  fontSize: fontSize ?? 20.sp,
                  fontWeight: FontWeight.bold,
                  color: colorText ?? Colors.white)),
        ),
      ),
    );
  }
}
