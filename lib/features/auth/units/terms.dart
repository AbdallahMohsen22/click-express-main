part of '../auth.dart';

class TermsScreen extends StatelessWidget {
  final String content;
  final String title;
  const TermsScreen(
      {super.key, required this.content, this.title = "الشروط والأحكام"});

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
          Center(child: Image.asset(AppImages.logo, height: 200.h)),
          SizedBox(height: 20.h),
          CustomText(
              text: title,
              color: Colors.black,
              fontSize: 24.sp,
              align: TextAlign.start,
              fontWeight: FontWeight.w700),
          SizedBox(height: 20.h),
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.w),
                child: Html(
                  data: content,
                  style: {
                    "body": Style(
                        fontSize: FontSize(18.sp),
                        color: Colors.black87,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w500,
                        lineHeight: LineHeight(1.6)),
                    "p": Style(margin: Margins.symmetric(vertical: 6.h)),
                    "li": Style(margin: Margins.symmetric(vertical: 4.h)),
                    "h1": Style(
                        fontSize: FontSize(22.sp), fontWeight: FontWeight.bold),
                    "h2": Style(
                        fontSize: FontSize(20.sp), fontWeight: FontWeight.bold),
                    "h3": Style(
                        fontSize: FontSize(18.sp), fontWeight: FontWeight.w600),
                  },
                ),
              ),
            ),
          ),
          // Spacer(),
          CustomButton(
              text: "رجوع",
              width: .7.sw,
              margin: EdgeInsets.only(bottom: 10.h),
              color: ColorManager.blueColor,
              borderRadius: 20.r,
              onTap: () => Navigator.pop(context)),
        ],
      ),
    );
  }
}
