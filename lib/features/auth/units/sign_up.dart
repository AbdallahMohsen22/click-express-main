part of '../auth.dart';

// ignore: must_be_immutable
class SignUp extends StatelessWidget {
  SignUp({super.key});
  bool? value = false;
  bool? show = false;
  final String countryISO = "JO";
  final TextEditingController _countryController = TextEditingController();
  String? code = "+962";
  var phoneController = TextEditingController();
  var emailController = TextEditingController();
  var fNameController = TextEditingController();
  var lNameController = TextEditingController();
  var cityController = TextEditingController();
  var areaController = TextEditingController();
  var nationalIdController = TextEditingController();
  var vehicleTypeController = TextEditingController(text: "car");
  var vehiclePlateController = TextEditingController();
  var vendorNameController = TextEditingController();
  var workPlaceController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  var licenseImage;
  var carImage;
  var profileImage;
  final _formKey = GlobalKey<FormState>();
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
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {},
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 35.w),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              if (AppCubit.get(context).accountType == 1)
                                CustomTextFormField(
                                    text: "اسم المتجر:",
                                    controller: vendorNameController,
                                    borderColor: Colors.transparent,
                                    hintText: "اكتب اسم المتجر",
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return '⚠️ الرجاء إدخال اسم البائع';
                                      }
                                      return null;
                                    },
                                    padding: EdgeInsets.only(bottom: 10.h),
                                    hintColor: Colors.white,
                                    fillColor: const Color(0xFF0EAD92)
                                        .withOpacity(.91)),
                              CustomTextFormField(
                                  text: "الاسم الاول :",
                                  colorText: ColorManager.brawnColor,
                                  hintText: "أدخل اسمك الاول",
                                  controller: fNameController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return '⚠️ الرجاء إدخال اسمك الاول';
                                    }
                                    return null;
                                  },
                                  keyboardType: TextInputType.name,
                                  padding: EdgeInsets.only(bottom: 10.h),
                                  borderColor: Colors.transparent,
                                  hintColor: Colors.white,
                                  fillColor:
                                      const Color(0xFF0EAD92).withOpacity(.91)),
                              CustomTextFormField(
                                  text: "اسم العائلة :",
                                  colorText: ColorManager.brawnColor,
                                  hintText: "أدخل اسم العائلة",
                                  controller: lNameController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return '⚠️ الرجاء إدخال اسم العائلة';
                                    }
                                    return null;
                                  },
                                  keyboardType: TextInputType.name,
                                  padding: EdgeInsets.only(bottom: 10.h),
                                  borderColor: Colors.transparent,
                                  hintColor: Colors.white,
                                  fillColor:
                                      const Color(0xFF0EAD92).withOpacity(.91)),
                              CustomTextFormField(
                                  text: "الرقم الوطني :",
                                  colorText: ColorManager.brawnColor,
                                  borderColor: Colors.transparent,
                                  controller: nationalIdController,
                                  keyboardType: TextInputType.number,
                                  hintText: " ادخل الرقم الوطني/الشخصي",
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(10),
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  validator: (value) {
                                    if (value == null ||
                                        value.trim().isEmpty ||
                                        value.length < 10) {
                                      return '⚠️ الرجاء إدخال الرقم الوطني';
                                    }
                                    return null;
                                  },
                                  padding: EdgeInsets.only(bottom: 10.h),
                                  hintColor: Colors.white,
                                  fillColor:
                                      const Color(0xFF0EAD92).withOpacity(.91)),
                              CustomTextFormField(
                                  text: "رقم الهاتف:",
                                  textDirection: TextDirection.ltr,
                                  controller: phoneController,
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
                                          headerTextStyle:
                                              GoogleFonts.montserrat(
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                      const Color(0xFF132235)),
                                          dialogTextStyle:
                                              GoogleFonts.montserrat(
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                      const Color(0xFF132235)),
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
                                  keyboardType: TextInputType.number,
                                  colorText: ColorManager.brawnColor,
                                  borderColor: Colors.transparent,
                                  hintText: "7XXXXXXXX",
                                  padding: EdgeInsets.only(bottom: 10.h),
                                  hintColor: Colors.white,
                                  fillColor:
                                      const Color(0xFF0EAD92).withOpacity(.91)),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                      child: StatefulBuilder(
                                          builder: (context, setState) =>
                                              CustomDropDown(
                                                text: "الموقع:",
                                                hintText: "من محافظة",
                                                types: citiesOrders,
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.trim().isEmpty) {
                                                    return '⚠️ الرجاء إدخال المحافظة';
                                                  }
                                                  return null;
                                                },
                                                onChanged: (val) {
                                                  setState(() {
                                                    if (val == 'الكل') {
                                                      print(val);
                                                      cityController.clear();
                                                    } else {
                                                      cityController =
                                                          TextEditingController(
                                                              text: val);
                                                      cityController.text = val;
                                                      cityController.text ==
                                                          val;
                                                    }
                                                  });
                                                },
                                                iconColor: Colors.white,
                                                borderColor: Colors.white,
                                                fillColor:
                                                    const Color(0xFF0EAD92)
                                                        .withOpacity(.91),
                                                hintColor: Colors.white,
                                                colorText: Colors.black,
                                                padding: EdgeInsets.only(
                                                    bottom: 10.h),
                                                decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xFF999999),
                                                    border: Border.all(
                                                        color: const Color(
                                                            0xFF737373),
                                                        width: 1.w),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            9.r)),
                                              ))),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: CustomTextFormField(
                                        text: " الموقع",
                                        borderColor: Colors.transparent,
                                        colorText: Colors.transparent,
                                        hintText: "المنطقة/الشارع",
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(
                                              RegExp(r'[\u0600-\u06FF\s]'))
                                        ],
                                        controller: areaController,
                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
                                            return '⚠️ الرجاء إدخال المنطقة';
                                          }
                                          return null;
                                        },
                                        padding: EdgeInsets.only(bottom: 10.h),
                                        hintColor: Colors.white,
                                        fillColor: const Color(0xFF0EAD92)
                                            .withOpacity(.91)),
                                  ),
                                ],
                              ),
                              if (AppCubit.get(context).accountType == 3 ||
                                  AppCubit.get(context).accountType == 2)
                                FormCaptains(
                                    workPlaceController,
                                    vehicleTypeController,
                                    vehiclePlateController,
                                    (f) => vehicleTypeController.text = f!,
                                    (f) => licenseImage = f,
                                    (f) => profileImage = f,
                                    (f) => carImage = f),
                              CustomTextFormField(
                                  text: "كلمة المرور :",
                                  borderColor: Colors.transparent,
                                  colorText: ColorManager.brawnColor,
                                  hintText: "*********",
                                  padding: EdgeInsets.only(bottom: 10.h),
                                  validator: (String? value) {
                                    RegExp regex = RegExp(
                                        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');
                                    if (value!.isEmpty) {
                                      return '⚠️ ${'Required'.tr()}';
                                    } else if (value.length <= 7) {
                                      return 'يجب أن تكون كلمة المرور أكثر أو تساوى من 8'
                                          .tr();
                                    } else if (!regex.hasMatch(value)) {
                                      return 'Enter password contain'.tr();
                                    } else {
                                      return null;
                                    }
                                  },
                                  secure: AuthCubit.get(context).isPassword,
                                  suffixIcon: IconButton(
                                      focusNode: FocusNode(skipTraversal: true),
                                      icon: Icon(AuthCubit.get(context).suffix,
                                          color: Colors.white),
                                      onPressed: () {
                                        AuthCubit.get(context)
                                            .changePasswordVisibility();
                                      }),
                                  textInputAction: TextInputAction.next,
                                  controller: passwordController,
                                  prefixIcon: const Icon(
                                      Icons.lock_open_outlined,
                                      color: Colors.white),
                                  hintColor: Colors.white,
                                  fillColor:
                                      const Color(0xFF0EAD92).withOpacity(.91)),
                              CustomTextFormField(
                                  text: "تأكيد كلمة المرور :",
                                  colorText: ColorManager.brawnColor,
                                  hintText: "*********",
                                  controller: confirmPasswordController,
                                  validator: (value) {
                                    if (value!.toString().isEmpty) {
                                      return '⚠️ ${'Required'.tr()}';
                                    } else if (confirmPasswordController.text !=
                                        passwordController.text) {
                                      return '⚠️ ${'pass Didnt Same  pass'.tr()}';
                                    }
                                    return null;
                                  },
                                  secure:
                                      AuthCubit.get(context).isConfirmPassword,
                                  suffixIcon: IconButton(
                                      focusNode: FocusNode(skipTraversal: true),
                                      icon: Icon(AuthCubit.get(context).suffix1,
                                          color: Colors.white),
                                      onPressed: () {
                                        AuthCubit.get(context)
                                            .changeConfirmPasswordVisibility();
                                      }),
                                  prefixIcon: const Icon(
                                      Icons.lock_open_outlined,
                                      color: Colors.white),
                                  borderColor: Colors.transparent,
                                  hintColor: Colors.white,
                                  fillColor:
                                      const Color(0xFF0EAD92).withOpacity(.91)),
                            ],
                          ),
                          StatefulBuilder(
                              builder: (context, setState) => InkWell(
                                    onTap: show == false
                                        ? () {
                                            setState(() {
                                              value = true;
                                            });
                                            setState(() {
                                              show = true;
                                            });
                                            final policies =
                                                AuthCubit.get(context)
                                                        .terms
                                                        ?.data
                                                        ?.policies ??
                                                    [];
                                            final allContent = policies
                                                .where((element) =>
                                                    element.forData ==
                                                    "general")
                                                .map((e) => e.content ?? "")
                                                .join("\n\n");

                                            MagicRouter.navigateTo(
                                                context,
                                                TermsScreen(
                                                    content:
                                                        allContent.isNotEmpty
                                                            ? allContent
                                                            : ""));
                                          }
                                        : () {},
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        StatefulBuilder(
                                            builder: (context, setState) =>
                                                InkWell(
                                                  onTap: () {
                                                    setState(() {
                                                      value = true;
                                                    });
                                                  },
                                                  child: Checkbox(
                                                    value: show == false
                                                        ? show
                                                        : value,
                                                    shape: const CircleBorder(),
                                                    activeColor:
                                                        ColorManager.blueColor,
                                                    onChanged: (v) {
                                                      setState(() {
                                                        value = v;
                                                      });
                                                    },
                                                  ),
                                                )),
                                        InkWell(
                                            onTap: () {
                                              setState(() {
                                                value = true;
                                              });
                                              setState(() {
                                                show = true;
                                              });
                                              final policies =
                                                  AuthCubit.get(context)
                                                          .terms
                                                          ?.data
                                                          ?.policies ??
                                                      [];
                                              final allContent = policies
                                                  .where((element) =>
                                                      element.forData ==
                                                      "general")
                                                  .map((e) => e.content ?? "")
                                                  .join("\n\n");
                                              MagicRouter.navigateTo(
                                                  context,
                                                  TermsScreen(
                                                      content:
                                                          allContent.isNotEmpty
                                                              ? allContent
                                                              : ""));
                                            },
                                            child: CustomText(
                                                text:
                                                    "الموافقة على الشروط والاحكام",
                                                color: const Color(0xFF1755FF),
                                                fontSize: 13.sp,
                                                textDecoration:
                                                    TextDecoration.underline,
                                                decorationColor:
                                                    const Color(0xFF1755FF),
                                                align: TextAlign.start,
                                                fontWeight: FontWeight.w600)),
                                      ],
                                    ),
                                  )),
                          state is SignUpLoading
                              ? const Center(
                                  child: CircularProgressIndicator(
                                      color: ColorManager.blueColor))
                              : CustomButton(
                                  text: "إنشاء حساب",
                                  color: ColorManager.blueColor,
                                  vertical: 10.h,
                                  onTap: () async {
                                    if (_formKey.currentState!.validate()) {
                                      String? fcm =  await getFcmToken() ;
                                      if (fcm != null) {
                                        String phone =
                                            phoneController.text.trim();
                                        if (!phone.startsWith("0")) {
                                          phone = "0$phone";
                                        }
                                        !value!
                                            ? showToast(
                                                msg:
                                                    "وافق أولا على الشروط والأحكام"
                                                        .tr(),
                                                state: ToastedStates.WARNING)
                                            : AuthCubit.get(context).signUp(
                                                phone,
                                                passwordController.text,
                                                fNameController.text,
                                                lNameController.text,
                                                cityController.text,
                                                areaController.text,
                                                nationalIdController.text,
                                                fcm,
                                                code,
                                                context,
                                                vendorName:
                                                    vendorNameController.text,
                                                licenseImage: licenseImage,
                                                profileImage: profileImage,
                                                carImage: carImage,
                                                vehiclePlate:
                                                    vehiclePlateController.text,
                                                workPlace:
                                                    workPlaceController.text,
                                                vehicleType:
                                                    vehicleTypeController.text);
                                      }
                                    }
                                  }),
                          SizedBox(height: 10.h)
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
