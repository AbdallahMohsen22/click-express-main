part of '../view.dart';

class FormDataProfile extends StatelessWidget {
  const FormDataProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();
    final profile = authCubit.getUserDataModel!.data!;
    return Column(
      children: [
        CustomTextFormField(
            borderRadius: 30.r,
            fillColor: Colors.white,
            padding: EdgeInsets.only(bottom: 10.h, right: 20.w, left: 20.w),
            controller: TextEditingController(
                text:
                    ("${profile.profile!.firstName ?? "---"} ${profile.profile!.lastName ?? '---'}")),
            enabled: false,
            prefixIcon: CustomText(
                text: "الأسم :",
                color: const Color(0xFF7C7D7E),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400),
            borderColor: const Color(0xFFE1E1E1)),
        CustomTextFormField(
            borderRadius: 30.r,
            fillColor: Colors.white,
            padding: EdgeInsets.only(bottom: 10.h, right: 20.w, left: 20.w),
            controller: TextEditingController(text: profile.email ?? ""),
            enabled: false,
            prefixIcon: CustomText(
                text: "البريد الاكتروني :",
                color: const Color(0xFF7C7D7E),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400),
            borderColor: const Color(0xFFE1E1E1)),
        CustomTextFormField(
            borderRadius: 30.r,
            fillColor: Colors.white,
            enabled: false,
            controller: TextEditingController(text: profile.phone ?? ""),
            prefixIcon: CustomText(
                text: "رقم الهاتف :",
                color: const Color(0xFF7C7D7E),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400),
            borderColor: const Color(0xFFE1E1E1),
            padding: EdgeInsets.only(bottom: 10.h, right: 20.w, left: 20.w)),
        Row(
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      child: CustomTextFormField(
                          borderRadius: 30.r,
                          fillColor: Colors.white,
                          enabled: false,
                          text: "العنوان :",
                          controller: TextEditingController(
                              text: profile.profile!.city ?? ""),
                          borderColor: const Color(0xFFE1E1E1),
                          padding: EdgeInsetsDirectional.only(
                              bottom: 10.h, end: 5.w, start: 20.w))),
                  Expanded(
                    child: CustomTextFormField(
                        borderRadius: 30.r,
                        fillColor: Colors.white,
                        enabled: false,
                        text: " ",
                        controller: TextEditingController(
                            text: profile.profile!.area ?? ""),
                        borderColor: const Color(0xFFE1E1E1),
                        padding: EdgeInsetsDirectional.only(
                            bottom: 10.h, start: 5.w, end: 20.w)),
                  ),
                ],
              ),
            ),
            SizedBox(width: 5.w)
          ],
        )
      ],
    );
  }
}
