import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable
class CustomDropDown extends StatefulWidget {
  CustomDropDown(
      {super.key,
      this.hintText,
      this.colorText,
      this.borderColor,
      this.padding,
      this.fillColor,
      this.hintColor,
      this.iconColor,
      this.decoration,
      this.types,
      this.sizeText,
      this.weightText,
      this.borderRadius,
      this.validator,
      this.text,
      this.onChanged});

  String? text;
  String? hintText;
  Color? borderColor;
  Color? colorText;
  Color? hintColor;
  Color? iconColor;
  Color? fillColor;
  double? borderRadius;
  FontWeight? weightText;
  double? sizeText;
  Decoration? decoration;
  EdgeInsetsGeometry? padding;
  List<String>? types;
  String? Function(String?)? validator;
  Function(String)? onChanged;

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding ?? EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.text != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: widget.text,
                  color: widget.colorText ?? Colors.black,
                  fontSize: widget.sizeText ?? 16.sp,
                  fontWeight: widget.weightText ?? FontWeight.w500,
                ),
                SizedBox(height: 7.h),
              ],
            ),
          DropdownButtonFormField<String>(
              isExpanded: true,
              borderRadius: BorderRadius.circular(widget.borderRadius ?? 15.r),
              value: selectedValue,
              style: GoogleFonts.roboto(
                  color: widget.hintColor ?? ColorManager.brawnColor,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w400),
              dropdownColor: Colors.white,
              validator: widget.validator,
              iconEnabledColor: widget.iconColor ?? Colors.white,
              iconDisabledColor: widget.iconColor ?? Colors.white,
              menuMaxHeight: 200.h,
              decoration: InputDecoration(
                fillColor: widget.fillColor ?? Colors.white,
                filled: true,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: widget.borderColor ?? Color(0xFFF2F2F2),
                        width: 1.w),
                    borderRadius:
                        BorderRadius.circular(widget.borderRadius ?? 15.r)),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: widget.borderColor ?? Color(0xFFF2F2F2),
                        width: 1.w),
                    borderRadius:
                        BorderRadius.circular(widget.borderRadius ?? 15.r)),
                disabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: widget.borderColor ?? Color(0xFFF2F2F2),
                        width: 1.w),
                    borderRadius:
                        BorderRadius.circular(widget.borderRadius ?? 15.r)),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: widget.borderColor ?? Color(0xFFF2F2F2),
                        width: 1.w),
                    borderRadius:
                        BorderRadius.circular(widget.borderRadius ?? 15.r)),
              ),
              hint: Center(
                  child: CustomText(
                      text: "  ${widget.hintText}",
                      color: widget.hintColor ?? const Color(0xFF2D2D2D),
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400)),
              items: widget.types
                      ?.map(
                        (e) => DropdownMenuItem<String>(
                          value: e,
                          child: CustomText(
                              text: e,
                              color: ColorManager.black2Color,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600),
                        ),
                      )
                      .toList() ??
                  [],
              alignment: AlignmentDirectional.center,
              onChanged: (val) {
                if (val == "الكل") {
                  setState(() {
                    selectedValue = null;
                  });
                } else {
                  setState(() {
                    selectedValue = val;
                  });
                }

                if (widget.onChanged != null && val != null) {
                  widget.onChanged!(val);
                }
              }),
        ],
      ),
    );
  }
}
