part of '../view.dart';

// ignore: must_be_immutable
class InfoData extends StatelessWidget {
  InfoData({super.key});
  bool? value = true;
  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();
    final profile = authCubit.getUserDataModel!;
    value = (profile.data!.user_code_status == "active" ? true : false);
    return Padding(
      padding: EdgeInsetsDirectional.only(start: 20.w, end: 30.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomText(
                  text: " تغيير الرقم السري",
                  color: Colors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400),
              InkWell(
                  onTap: () {
                    MagicRouter.navigateTo(context, ChangePassword());
                  },
                  child: const Icon(Icons.arrow_forward_outlined)),
            ],
          ),
          SizedBox(height: 20.h),
          if (profile.data!.isVerifiedId == 0)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text.rich(
                  maxLines: 3,
                  TextSpan(
                    text: 'يرجى اضافه الهويه لاعتماد\nطلباتك التي تزيد عن ',
                    style: GoogleFonts.inter(
                        color: Colors.black,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400),
                    children: [
                      TextSpan(
                          text:
                              '${AppCubit.get(context).accountType == 0 ? 20 : AppCubit.get(context).accountType == 1 ? 70 : 50} دينار',
                          style: GoogleFonts.inter(
                              color: const Color(0xFFFF0000),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    showDialog(
                        useRootNavigator: false,
                        context: context,
                        builder: (context) =>
                            PickImageDialog(idImage: "idImage"));
                  },
                  child: Container(
                    height: 30.h,
                    width: 30.w,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: const Color(0xFFE5E5E5)),
                    child: Center(
                        child: Icon(Icons.camera_alt_outlined, size: 20.w)),
                  ),
                )
              ],
            ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                  text: "كود خاص يدخله السائق",
                  color: Colors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  StatefulBuilder(
                    builder: (context, setState) => Transform.scale(
                      scale: .7,
                      alignment: AlignmentDirectional.topCenter,
                      child: Switch(
                        value: value!,
                        inactiveThumbColor: Colors.grey[300],
                        inactiveTrackColor:
                            const Color(0xFFD7D7D7).withOpacity(.36),
                        activeTrackColor:
                            const Color(0xFFD7D7D7).withOpacity(.36),
                        trackOutlineColor:
                            const WidgetStatePropertyAll(Colors.transparent),
                        activeColor: const Color(0xFFC51414),
                        onChanged: (v) {
                          setState(() {
                            value = v;
                            AuthCubit.get(context).updateProfile(
                                user_code_status:
                                    value == true ? "active" : "inactive");
                          });
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: 5.w),
                  Container(
                    height: 45.h,
                    width: 120.w,
                    decoration: BoxDecoration(color: Colors.white, boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(.25),
                          blurRadius: 4,
                          offset: const Offset(0, 4),
                          spreadRadius: 0)
                    ]),
                    child: Center(
                        child: CustomText(
                            text: profile.data!.user_code ?? " ",
                            color: ColorManager.blueColor,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w400)),
                  )
                ],
              ),
            ],
          ),
          CustomText(
              text: " لتأكيد استلام الطرد.وإثبات العهده",
              color: Colors.black,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400),
          SizedBox(height: 10.h),
          // CustomText(
          //     text: " إلغاء الحساب",
          //     color: Colors.black,
          //     fontSize: 14.sp,
          //     textDecoration: TextDecoration.underline,
          //     decorationColor: Colors.grey,
          //     fontWeight: FontWeight.w400)
        ],
      ),
    );
  }
}
