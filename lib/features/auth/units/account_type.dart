part of '../auth.dart';

class AccountType extends StatelessWidget {
  const AccountType({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.white,
              statusBarIconBrightness: Brightness.dark),
          leading: const SizedBox(),
          toolbarHeight: 0),
      body: Column(
        children: [
          Padding(
              padding: EdgeInsets.only(bottom: 17.h, top: 20.h),
              child: Image.asset(AppImages.logo, height: 390.h)),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                        text: " نوع الحساب المراد تسجيله",
                        color: const Color(0xFF000000).withOpacity(.45),
                        fontSize: 15.sp,
                        align: TextAlign.start,
                        fontWeight: FontWeight.bold),
                    SizedBox(height: 20.h),
                    CustomButton(
                        text: "مستخدم شخصي",
                        vertical: 18.h,
                        color: ColorManager.blueColor,
                        onTap: () {
                          AppCubit.get(context).accountType = 0;
                          MagicRouter.navigateTo(context, const Auth());
                        }),
                    SizedBox(height: 15.h),
                    CustomButton(
                        text: "متجر",
                        color: ColorManager.blueColor.withOpacity(.72),
                        vertical: 18.h,
                        onTap: () {
                          AppCubit.get(context).accountType = 1;
                          MagicRouter.navigateTo(context, const Auth());
                        }),
                    SizedBox(height: 15.h),
                    CustomButton(
                        text: "منتجي الادارة",
                        color: ColorManager.greenColor,
                        vertical: 18.h,
                        onTap: () {
                          AppCubit.get(context).accountType = 2;
                          MagicRouter.navigateTo(context, const Auth());
                        }),
                    SizedBox(height: 15.h),
                    CustomButton(
                        text: "كباتن",
                        color: ColorManager.greenColor.withOpacity(.7),
                        vertical: 18.h,
                        onTap: () {
                          AppCubit.get(context).accountType = 3;
                          MagicRouter.navigateTo(context, const Auth());
                        }),
                    SizedBox(height: 15.h)
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
