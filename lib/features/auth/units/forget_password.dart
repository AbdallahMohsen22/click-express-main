part of '../auth.dart';

// ignore: must_be_immutable
class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});
  bool? value = false;
  final String countryISO = "JO";
  final TextEditingController _countryController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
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
                          text: "إرسال OTP",
                          color: Colors.black,
                          fontSize: 24.sp,
                          align: TextAlign.start,
                          fontWeight: FontWeight.w700),
                      SizedBox(height: 20.h),
                      Form(
                        key: _formKey,
                        child: CustomTextFormField(
                            // text: "رقم الهاتف:",
                            textDirection: TextDirection.ltr,
                            controller: phoneController,
                            textInputAction: TextInputAction.done,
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
                      ),
                      SizedBox(height: 200.h),
                      state is ForgetPasswordLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                  color: ColorManager.blueColor))
                          : CustomButton(
                              text: "إرسال",
                              color: ColorManager.blueColor,
                              borderRadius: 20.r,
                              onTap: () async {
                                if (_formKey.currentState!.validate()) {
                                  String phone = phoneController.text.trim();
                                  if (!phone.startsWith("0")) {
                                    // phone = "$phone";
                                    phone = "0$phone";
                                  }
                                  AuthCubit.get(context)
                                      .forgetPassword(phone, context);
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
