part of '../auth.dart';

// ignore: must_be_immutable
class Login extends StatelessWidget {
  Login({super.key});
  bool? value = false;
  final String countryISO = "JO";
  final TextEditingController _countryController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String? code = "+962";
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {},
      builder: (context, state) {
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
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                    padding: EdgeInsets.only(bottom: 10.h, top: 50.h),
                    child: Image.asset(AppImages.logo, height: 250.h)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                          text: "تسجيل الدخول",
                          color: Colors.black,
                          fontSize: 24.sp,
                          align: TextAlign.start,
                          fontWeight: FontWeight.w700),
                      SizedBox(height: 20.h),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            CustomTextFormField(
                                text: "رقم الهاتف:",
                                textDirection: TextDirection.ltr,
                                controller: phoneController,
                                textInputAction: TextInputAction.next,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(9),
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                suffixIcon: Focus(
                                  focusNode: FocusNode(skipTraversal: true),
                                  child: Directionality(
                                    textDirection: TextDirection.ltr,
                                    child: CountryCodePicker(
                                        padding: EdgeInsets.zero,
                                        margin: EdgeInsetsDirectional.zero,
                                        onChanged: (country) {
                                          _countryController.text =
                                              country.name ?? '';
                                          code = country.dialCode!;
                                        },
                                        initialSelection: countryISO,
                                        showFlag: true,
                                        flagWidth: 30.w,
                                        flagDecoration: const ShapeDecoration(
                                            shape: CircleBorder()),
                                        showDropDownButton: true,
                                        alignLeft: false,
                                        headerTextStyle: GoogleFonts.montserrat(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xFF132235)),
                                        dialogTextStyle: GoogleFonts.montserrat(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xFF132235)),
                                        textStyle: GoogleFonts.montserrat(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xFF132235)),
                                        searchStyle: GoogleFonts.montserrat(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xFF132235))),
                                  ),
                                ),
                                validator: Validator.validateMobile,
                                keyboardType: TextInputType.phone,
                                colorText: ColorManager.brawnColor,
                                borderColor: Colors.transparent,
                                hintText: "7XXXXXXXX",
                                padding: EdgeInsets.only(bottom: 10.h),
                                hintColor: const Color(0xFF6F6F6F),
                                fillColor: const Color(0xFFF2F2F2)),
                            SizedBox(height: 10.h),
                            CustomTextFormField(
                                hintText: "ادخل كلمة المرور",
                                text: "كلمة المرور",
                                controller: passwordController,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return '⚠️ ${'Please enter password'.tr()}';
                                  } else {
                                    return null;
                                  }
                                },
                                suffixIcon: IconButton(
                                    focusNode: FocusNode(skipTraversal: true),
                                    icon: Icon(AuthCubit.get(context).suffix,
                                        color: const Color(0xFF6F6F6F)),
                                    onPressed: () {
                                      AuthCubit.get(context)
                                          .changePasswordVisibility();
                                    }),
                                secure: AuthCubit.get(context).isPassword,
                                hintColor: const Color(0xFF6F6F6F),
                                fillColor: const Color(0xFFF2F2F2))
                          ],
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                MagicRouter.navigateTo(
                                    context, ForgetPassword());
                              },
                              child: CustomText(
                                  text: "هل نسيت كلمة المرور؟",
                                  color: Colors.black,
                                  fontSize: 18.sp,
                                  decorationColor: Colors.black45,
                                  textDecoration: TextDecoration.underline,
                                  align: TextAlign.start,
                                  fontWeight: FontWeight.w400),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                StatefulBuilder(
                                  builder: (context, setState) => Switch(
                                    value: value!,
                                    inactiveThumbColor: Colors.white,
                                    inactiveTrackColor: Colors.grey[300],
                                    trackOutlineColor:
                                        const WidgetStatePropertyAll(
                                            Colors.white),
                                    activeColor: ColorManager.blueColor,
                                    onChanged: (v) {
                                      setState(() {
                                        value = v;
                                      });
                                    },
                                  ),
                                ),
                                CustomText(
                                    text: "تذكرني",
                                    color: const Color(0xFF007EB0),
                                    fontSize: 20.sp,
                                    align: TextAlign.start,
                                    fontWeight: FontWeight.w700),
                              ],
                            )
                          ]),
                      SizedBox(height: 40.h),
                      state is SignInLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                  color: ColorManager.blueColor))
                          : CustomButton(
                              text: "تسجيل الدخول",
                              color: ColorManager.blueColor,
                              borderRadius: 20.r,
                              onTap: () async {
                                if (_formKey.currentState!.validate()) {
                                  // print(id);
                                  String? fcm = await getFcmToken();
                                  if (fcm != null) {
                                    String phone = phoneController.text.trim();
                                    if (!phone.startsWith("0")) {
                                      // phone = "$phone";
                                      phone = "0$phone";
                                    }
                                    var type =
                                        AppCubit.get(context).accountType;
                                    var accountType = (type == 0
                                        ? "customer"
                                        : type == 1
                                            ? "vendor"
                                            : type == 2
                                                ? "management_producers"
                                                : type == 3
                                                    ? "driver"
                                                    : " ");
                                    AuthCubit.get(context).signIn(
                                        phone,
                                        passwordController.text,
                                        fcm,
                                        accountType,
                                        context);
                                    CacheHelper.putBool(
                                        SharedKeys.remember, value);
                                    remember = CacheHelper.getBool(
                                        SharedKeys.remember);
                                  }
                                }
                              })
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
