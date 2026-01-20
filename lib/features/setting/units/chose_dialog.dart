part of '../view.dart';

choseDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.r)),
        child: Container(
          height: 300.h,
          margin: EdgeInsets.symmetric(vertical: 25.h, horizontal: 20.w),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(18.r)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                  text: "حدد الخدمة المطلوبة",
                  fontSize: 16.sp,
                  align: TextAlign.start,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.brawnColor),
              SizedBox(height: 20.h),
              CustomButton(
                  vertical: 18.h,
                  text: "ارسال طرد",
                  onTap: () {
                    MagicRouter.navigateTo(
                        context, const SendOrDeliverPackage(isSend: true));
                  }),
              SizedBox(height: 20.h),
              CustomButton(
                  vertical: 18.h,
                  color: ColorManager.greenColor,
                  text: "جلب طرد",
                  onTap: () {
                    MagicRouter.navigateTo(
                        context, const SendOrDeliverPackage(isSend: false));
                  })
            ],
          ),
        ),
      );
    },
  );
}
