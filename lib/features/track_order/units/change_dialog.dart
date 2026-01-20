part of '../view.dart';

class ChangeDialog extends StatelessWidget {
  const ChangeDialog({super.key, this.text, this.onTap});
  final String? text;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.r)),
      child: Container(
        height: 200.h,
        margin: EdgeInsets.symmetric(vertical: 25.h, horizontal: 20.w),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(18.r)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
                text: text ?? "هل ترغب بتغير الكابتن؟",
                fontSize: 20.sp,
                align: TextAlign.center,
                fontWeight: FontWeight.w500),
            SizedBox(height: 35.h),
            CustomButton(
                vertical: 15.h,
                text: "تاكيد",
                width: .6.sw,
                onTap: onTap ??
                    () {
                      MagicRouter.pop();
                    })
          ],
        ),
      ),
    );
  }
}
