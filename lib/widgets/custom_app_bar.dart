import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:click_express/core/router/router.dart';
import 'package:click_express/widgets/custom_text.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar(
      {super.key,
      this.text,
      this.isIcon = true,
      this.top,
      this.onPressed,
      this.widget});
  final String? text;
  final bool? isIcon;
  final Widget? widget;
  final double? top;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          EdgeInsets.only(bottom: 10.h, right: 10.w, left: 10.w, top: top ?? 0),
      decoration: BoxDecoration(
          color: const Color(0xFF4B90BC),
          borderRadius:
              BorderRadiusDirectional.only(bottomEnd: Radius.circular(30.r))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          isIcon!
              ? (widget ??
                  IconButton(
                      onPressed: onPressed ??
                          () {
                            MagicRouter.pop();
                          },
                      icon: Icon(Icons.arrow_back_outlined,
                          color: Colors.white, size: 35.w)))
              : SizedBox(width: 35.w),
          Container(
            padding: text == "الطلبات المنشأه من الكابتن"
                ? EdgeInsets.all(5)
                : EdgeInsets.zero,
            decoration: text == "الطلبات المنشأه من الكابتن"
                ? BoxDecoration(
                    color: const Color(0xFF1DCEBA).withOpacity(.23),
                    borderRadius: BorderRadius.circular(20.r),
                    border:
                        Border.all(color: const Color(0xFF1DCEBA), width: 1.w))
                : BoxDecoration(),
            child: CustomText(
                text: text ?? "جدول تسعيرة",
                color:text == "الطلبات المنشأه من الكابتن"?Colors.black: Colors.white,
                fontSize: 20.sp,
                fontWeight: FontWeight.w700),
          ),
          SizedBox(width: 20.w)
        ],
      ),
    );
  }
}
