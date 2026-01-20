import 'package:click_express/core/router/router.dart';
import 'package:click_express/features/auth/auth.dart';
import 'package:click_express/widgets/custom_button.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});
  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  late PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  final pageDetails = [
    {
      "title": "أهلاً بك في عالم كليك إكسبريس!",
      "image": "assets/images/onboard1.png",
      "description": "مرحبًا بك في عالم التوصيل الذكي — حيث كل شيء أقرب."
    },
    {
      "title": "أهلًا بك في Click Express",
      "image": "assets/images/onboard2.png",
      "description": "معنا، توصيلك أسرع وأسهل من أي وقت."
    },
    {
      "title": "إبدأ التوصيل الآن",
      "image": "assets/images/onboard3.png",
      "description":
          "مرحبًا بك في عالم التوصيل الذكي! نوصلك بسرعة... ونخدمك بثقة."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView.builder(
        controller: _pageController,
        itemCount: pageDetails.length,
        physics: const BouncingScrollPhysics(),
        onPageChanged: (index) {
          setState(() => _currentIndex = index);
        },
        itemBuilder: (context, index) {
          return CustomPagesDetails(
            pageDetails: pageDetails[index],
            currentIndex: _currentIndex,
            controller: _pageController,
          );
        },
      ),
    );
  }
}

class CustomPagesDetails extends StatelessWidget {
  const CustomPagesDetails({
    super.key,
    required this.pageDetails,
    required this.currentIndex,
    required this.controller,
  });

  final pageDetails;
  final int currentIndex;
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          children: [
            SizedBox(height: 10.h),
            Image.asset(pageDetails["image"],
                height: .65.sh, fit: BoxFit.cover),
            // SizedBox(height: .15.sh),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: "# ",
                  color: currentIndex == 2
                      ? Colors.black
                      : const Color(0xFFE8453C),
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                ),
                CustomText(
                  text: pageDetails["title"],
                  color: Colors.black,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(
              text: pageDetails["description"],
              color: Colors.black,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
            SizedBox(height: 20.h),

            // Indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 7.w),
                  height: 12.h,
                  width: 12.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: currentIndex == index
                        ? const Color(0xFF0666A3)
                        : Colors.white,
                    border:
                        Border.all(color: const Color(0xFF0666A3), width: 1.w),
                  ),
                );
              }),
            ),

            SizedBox(height: 30.h),

            CustomButton(
              text: currentIndex == 2 ? "تخطي" : "التالي",
              vertical: 18.h,
              onTap: () {
                if (currentIndex == 2) {
                  MagicRouter.navigateTo(context, const AccountType());
                } else {
                  controller.nextPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
