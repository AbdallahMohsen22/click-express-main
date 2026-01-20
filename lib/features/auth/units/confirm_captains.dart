part of '../auth.dart';

class ConfirmCaptains extends StatelessWidget {
  const ConfirmCaptains({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        CacheHelper.putString(SharedKeys.token, '');
        token = CacheHelper.getString(SharedKeys.token);
        MagicRouter.navigateAndPopAll(AccountType());
        return true;
      },
      child: Scaffold(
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
                padding: EdgeInsets.only(top: 50.h),
                child: Image.asset(AppImages.logo, height: 300.h)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 35.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                      text: "تم استلام طلبك ونحن نقوم حاليا بمراجعة",
                      fontWeight: FontWeight.w900,
                      align: TextAlign.center,
                      googlefont: "roboto",
                      fontSize: 24.sp),
                  SizedBox(height: 20.h),
                  CustomText(
                      text:
                          "شكرا لتسجيلك معنا سنقوم  بابلاغك بمجرد تفعيل حسابك انتظر قليلا",
                      fontWeight: FontWeight.w400,
                      googlefont: "roboto",
                      align: TextAlign.center,
                      fontSize: 20.sp),
                  SizedBox(height: 150.h),
                  CustomButton(
                      text: "تسجيل خروج",
                      // color: ColorManager.greenColor,
                      onTap: () {
                        CacheHelper.putString(SharedKeys.token, '');
                        token = CacheHelper.getString(SharedKeys.token);
                        MagicRouter.navigateAndPopAll(AccountType());
                      })
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
