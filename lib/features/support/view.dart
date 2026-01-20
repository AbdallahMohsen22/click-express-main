import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:click_express/core/router/router.dart';
import 'package:click_express/features/auth/auth.dart';
import 'package:click_express/features/support/cubit/support_cubit.dart';
import 'package:click_express/widgets/custom_app_bar.dart';
import 'package:click_express/widgets/custom_button.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

import '../auth/cubit/auth_cubit.dart';

class Support extends StatefulWidget {
  const Support({super.key});

  @override
  State<Support> createState() => _SupportState();
}

class _SupportState extends State<Support> {
  @override
  void initState() {
    SupportCubit.get(context).getSupport();
    AuthCubit.get(context).getTerms();
    super.initState();
  }

  TextEditingController? controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final supportCubit = context.watch<SupportCubit>();
    final data = supportCubit.getSupportModel;
    return Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        backgroundColor: const Color(0xFFFAFAFA),
        appBar: AppBar(
            elevation: 0,
            backgroundColor: const Color(0xFF4B90BC),
            systemOverlayStyle: const SystemUiOverlayStyle(
                statusBarColor: Colors.transparent,
                statusBarIconBrightness: Brightness.dark),
            leading: const SizedBox(),
            toolbarHeight: 0),
        body: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(text: "الدعم الفني"),
              SizedBox(height: 20.h),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(start: 20.w, end: 10.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSupportItem(
                          title: "📄 الشروط والأحكام",
                          onTap: () {
                            final policies =
                                AuthCubit.get(context).terms?.data?.policies ??
                                    [];
                            final allContent = policies
                                .where(
                                    (element) => element.forData == "general")
                                .map((e) => e.content ?? "")
                                .join("\n\n");
                            MagicRouter.navigateTo(
                                context,
                                TermsScreen(
                                    content: allContent.isNotEmpty
                                        ? allContent
                                        : ""));
                          },
                          subtitle:
                              "إقرأ القوانين والتعليمات الخاصة باستخدام التطبيق.",
                          color: Colors.grey.shade700,
                          image: "assets/images/support_person.png",
                        ),
                        _buildSupportItem(
                            icon: "assets/images/whatsapp.png",
                            title: "تواصل عبر الواتس",
                            onTap: () {
                              if (data != null) {
                                launchUrlCustom(
                                    "https://wa.me/${data.data!.publicPhone}");
                              }
                            },
                            subtitle:
                                "هل تواجه مشكلة؟ اضغط هنا للتحدث مع فريق الدعم مباشرة عبر واتساب.",
                            color: Colors.green),
                        _buildSupportItem(
                            title: "🌐 تابعنا على مواقع التواصل",
                            titleWidget: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                    text: "روابط مباشرة إلى صفحاتنا على",
                                    fontSize: 15.sp,
                                    googlefont: "montserrat",
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black),
                                InkWell(
                                    onTap: () {
                                      launchUrlCustom(
                                          "https://www.facebook.com/profile.php?id=61580649166153");
                                    },
                                    child: CustomText(
                                        text: "فيسبوك",
                                        fontSize: 15.sp,
                                        googlefont: "montserrat",
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black)),
                                InkWell(
                                    onTap: () {
                                      launchUrlCustom(
                                          "https://www.instagram.com/clickexpress.jo?igsh=MXd6bWlidzZ6bXQ2YQ==");
                                    },
                                    child: CustomText(
                                        text: "انستغرام",
                                        fontSize: 15.sp,
                                        googlefont: "montserrat",
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black)),
                                InkWell(
                                    onTap: () {
                                      launchUrlCustom(
                                          "https://www.youtube.com/channel/UCxcvKNEzQId9tHPa-RGWlwQ");
                                    },
                                    child: CustomText(
                                        text: "اليوتيوب",
                                        fontSize: 15.sp,
                                        googlefont: "montserrat",
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black))
                              ],
                            ),
                            subtitle:
                                "روابط مباشرة إلى صفحاتنا على \nفيسبوك \nانستغرام \nاليوتيوب.",
                            color: Colors.blue),
                        _buildSupportItem(
                            title: "🔗 مشاركة التطبيق",
                            subtitle: "شارك رابط تحميل تطبيق كليك مع أصدقائك.",
                            onTap: () {
                              SharePlus.instance.share(ShareParams(
                                  text:
                                      'https://play.google.com/store/apps/details?id=com.metafortech.clickexpress',
                                  title:
                                      "شارك رابط تحميل تطبيق كليك مع أصدقائك."));
                            },
                            color: Colors.black87),
                        _buildSupportItem(
                            icon: "assets/images/about.png",
                            title: "من نحن؟",
                            onTap: () {
                              launchUrlCustom("http://www.clickexpress-jo.com");
                            },
                            subtitle: data != null
                                ? data.data!.aboutUsContent!
                                : "تعرّف على فكرة التطبيق ورسالتنا وخدماتنا",
                            color: Colors.blueAccent),
                        SizedBox(height: 20.h),
                        CustomText(
                            text: "ارسل ملاحظاتك او شكوى",
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w400,
                            color: ColorManager.brawnColor),
                        SizedBox(height: 8.h),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                width: 275.w,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8.08.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(.25),
                                      blurRadius: 4,
                                      offset: const Offset(0, 4),
                                    )
                                  ],
                                ),
                                child: TextField(
                                  maxLines: 3,
                                  controller: controller,
                                  onTapOutside: (event) {
                                    FocusScope.of(context).unfocus();
                                  },
                                  onChanged: (value) {
                                    setState(() {
                                      controller!.text = value;
                                    });
                                  },
                                  decoration: InputDecoration(
                                      border: InputBorder.none,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 12.w, vertical: 12.h)),
                                ),
                              ),
                            ),
                            SizedBox(width: 10.w),
                            CustomButton(
                                color: controller!.text.isEmpty
                                    ? Colors.grey
                                    : ColorManager.blueColor,
                                text: "إرسال",
                                fontSize: 16.sp,
                                width: .2.sw,
                                vertical: 8.h,
                                borderRadius: 5.r,
                                onTap: controller!.text.isEmpty
                                    ? () {}
                                    : () async {
                                        await supportCubit
                                            .sendFeedback(controller!.text);
                                        controller!.clear();
                                      })
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  Widget _buildSupportItem(
      {String? image,
      String? icon,
      Widget? titleWidget,
      void Function()? onTap,
      required String title,
      required String subtitle,
      required Color color}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: InkWell(
        onTap: onTap ?? () {},
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          if (icon != null) Image.asset(icon, height: 24.h),
                          if (icon != null) SizedBox(width: 10.w),
                          Column(
                            children: [
                              CustomText(
                                  text: title,
                                  googlefont: "montserrat",
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black),
                            ],
                          )
                        ],
                      ),
                      if (image != null)
                        Padding(
                          padding: EdgeInsetsDirectional.only(end: 20.w),
                          child: Image.asset(image),
                        ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Padding(
                    padding: EdgeInsetsDirectional.only(start: 20.w),
                    child: titleWidget ??
                        CustomText(
                            text: subtitle,
                            fontSize: 15.sp,
                            googlefont: "montserrat",
                            fontWeight: FontWeight.w400,
                            color: Colors.black),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
