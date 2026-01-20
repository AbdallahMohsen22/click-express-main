import 'package:flutter/material.dart';
import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable
class CustomText extends StatelessWidget {
  String? text;
  Color? color;
  Color? decorationColor;
  double? fontSize;
  var fontWeight;
  var align;
  var space;
  var googlefont = "poppins";
  var height;
  var maxLines;
  var textHeight;
  var textDirection;
  var width;
  TextDecoration? textDecoration;
  CustomText(
      {super.key,
      this.space,
      this.decorationColor,
      this.textDecoration,
      this.textDirection,
      this.width,
      this.googlefont = "poppins",
      this.maxLines,
      this.height,
      this.align,
      this.textHeight,
      required this.text,
      this.color = ColorManager.blackColor,
      this.fontSize,
      this.fontWeight = FontWeight.bold});
  @override
  Widget build(BuildContext context) {
    return Text(text ?? "",
        overflow: TextOverflow.ellipsis,
        style: googlefont == "poppins"
            ? GoogleFonts.poppins(
                letterSpacing: space,
                fontSize: fontSize,
                fontWeight: fontWeight,
                color: color ?? Colors.black,
                height: textHeight,
                decorationColor: decorationColor,
                decoration: textDecoration)
            : googlefont == "montserrat"
                ? GoogleFonts.montserrat(
                    letterSpacing: space,
                    fontSize: fontSize,
                    fontWeight: fontWeight,
                    color: color ?? Colors.black,
                    height: textHeight,
                    decorationColor: decorationColor,
                    decoration: textDecoration)
                : googlefont == "roboto"
                    ? GoogleFonts.roboto(
                        letterSpacing: space,
                        fontSize: fontSize,
                        fontWeight: fontWeight,
                        color: color ?? Colors.black,
                        height: textHeight,
                        decorationColor: decorationColor,
                        decoration: textDecoration)
                    : GoogleFonts.inter(
                        letterSpacing: space,
                        fontSize: fontSize,
                        fontWeight: fontWeight,
                        color: color ?? Colors.black,
                        height: textHeight,
                        decorationColor: decorationColor,
                        decoration: textDecoration),
        maxLines: maxLines ?? 25,
        textAlign: align ?? TextAlign.start);
  }
}
