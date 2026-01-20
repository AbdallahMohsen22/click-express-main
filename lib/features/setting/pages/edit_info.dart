part of '../view.dart';

class EditInfo extends StatefulWidget {
  const EditInfo({super.key});

  @override
  State<EditInfo> createState() => _EditInfoState();
}

class _EditInfoState extends State<EditInfo> {
  var phoneController = TextEditingController();
  var emailController = TextEditingController();
  var fNameController = TextEditingController();
  var lNameController = TextEditingController();
  var cityController = TextEditingController();
  var areaController = TextEditingController();
  var nationalIdController = TextEditingController();

  var vehicleTypeController = TextEditingController();
  var vehiclePlateController = TextEditingController();
  var vendorNameController = TextEditingController();
  var workPlaceController = TextEditingController();
  var image;
  var license_image;
  var car_image;
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    if (AuthCubit.get(context).getUserDataModel != null) {
      AppCubit.get(context).image = null;
      var data = AuthCubit.get(context).getUserDataModel!.data;
      phoneController.text = (data!.phone) ?? "";
      emailController.text = data.email ?? "";
      fNameController.text = data.profile!.firstName ?? "";
      lNameController.text = data.profile!.lastName ?? "";
      cityController.text = data.profile!.city ?? "";
      areaController.text = data.profile!.area ?? "";
      nationalIdController.text = data.profile!.national_id ?? "";
      image = data.profile!.profileImage ?? "";
      license_image = data.profile!.license_image ?? "";
      car_image = data.profile!.car_image ?? "";
      vehicleTypeController.text = data.profile!.vehicle_type ?? "";
      vehiclePlateController.text = data.profile!.vehicle_plate ?? "";
      vendorNameController.text = data.profile!.vendor_name ?? "";
      workPlaceController.text = data.profile!.work_place ?? "";
    }
    super.initState();
  }

  final picker = ImagePicker();
  Future<void> pickImage(Function(File?) onPicked) async {
    final picker = ImagePicker();

    await showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: CustomText(text: 'التقاط من الكاميرا'),
              onTap: () async {
                final picked =
                    await picker.pickImage(source: ImageSource.camera);
                if (picked != null) {
                  final file = File(picked.path);
                  onPicked(file);
                  setState(() {});
                }
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: CustomText(text: 'اختيار من المعرض'),
              onTap: () async {
                final picked =
                    await picker.pickImage(source: ImageSource.gallery);
                if (picked != null) {
                  final file = File(picked.path);
                  onPicked(file);
                  setState(() {});
                }
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  File? licenseImage;
  File? carImage;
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
      body: BlocConsumer<AppCubit, AppState>(
        listener: (context, state) {
          if (state is ImageCamera || state is ImageGallery) {
            setState(() {
              image = AppCubit.get(context).image;
            });
          }
        },
        builder: (context, state) {
          return BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is GetUserDataSuccess) {
                AppCubit.get(context).image = null;
                phoneController.text = (state.data!.data!.phone) ?? "";
                emailController.text = state.data!.data!.email ?? "";
                fNameController.text =
                    state.data!.data!.profile!.firstName ?? "";
                lNameController.text =
                    state.data!.data!.profile!.lastName ?? "";
                cityController.text = state.data!.data!.profile!.city ?? "";
                areaController.text = state.data!.data!.profile!.area ?? "";
                nationalIdController.text =
                    state.data!.data!.profile!.national_id ?? "";
                image = state.data!.data!.profile!.profileImage ?? "";
                license_image = state.data!.data!.profile!.license_image ?? "";
                car_image = state.data!.data!.profile!.car_image ?? "";
                vehicleTypeController.text =
                    state.data!.data!.profile!.vehicle_type ?? "";
                vehiclePlateController.text =
                    state.data!.data!.profile!.vehicle_plate ?? "";
                vendorNameController.text =
                    state.data!.data!.profile!.vendor_name ?? "";
                workPlaceController.text =
                    state.data!.data!.profile!.work_place ?? "";
              }
            },
            builder: (context, state) {
              final authCubit = context.watch<AuthCubit>();
              return SafeArea(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(width: 10.w),
                            InkWell(
                                onTap: () {
                                  MagicRouter.pop();
                                },
                                child: Icon(Icons.arrow_back_ios,
                                    color: Colors.black, size: 40.w))
                          ],
                        ),
                        SizedBox(height: 20.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Column(
                            children: [
                              Stack(
                                alignment: AlignmentDirectional.bottomStart,
                                children: [
                                  Padding(
                                      padding: EdgeInsetsDirectional.only(
                                          start: 10.w),
                                      child: AppCubit.get(context).image != null
                                          ? Container(
                                              width: 100.w,
                                              height: 100.h,
                                              clipBehavior: Clip.antiAlias,
                                              decoration: const BoxDecoration(
                                                  color: ColorManager.blueColor,
                                                  shape: BoxShape.circle),
                                              child: Image(
                                                  image: FileImage(
                                                      AppCubit.get(context)
                                                          .image!),
                                                  fit: BoxFit.cover))
                                          : Container(
                                              width: 100.w,
                                              height: 100.h,
                                              clipBehavior: Clip.antiAlias,
                                              decoration: const BoxDecoration(
                                                  color: ColorManager.blueColor,
                                                  shape: BoxShape.circle),
                                              child: CachedNetworkImage(
                                                  imageUrl: image,
                                                  errorListener: (p0) => Icon(
                                                      Icons.person_outline,
                                                      color: Colors.white,
                                                      size: 40.w),
                                                  errorWidget: (context, url,
                                                          error) =>
                                                      Icon(Icons.person_outline,
                                                          color: Colors.white,
                                                          size: 40.w),
                                                  fit: BoxFit.cover,
                                                  height: 20.h))),
                                  PositionedDirectional(
                                      bottom: 5.h,
                                      start: 3,
                                      child: InkWell(
                                        onTap: () {
                                          showDialog(
                                              useRootNavigator: false,
                                              context: context,
                                              builder: (context) =>
                                                  PickImageDialog());
                                        },
                                        child: CircleAvatar(
                                            radius: 15.r,
                                            backgroundColor:
                                                ColorManager.primaryColor,
                                            child: Icon(
                                                Icons.camera_alt_outlined,
                                                color: Colors.white,
                                                size: 20.w)),
                                      ))
                                ],
                              ),
                              SizedBox(height: 10.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: CustomTextFormField(
                                        borderRadius: 30.r,
                                        fillColor: Colors.white,
                                        padding: EdgeInsetsDirectional.only(
                                            bottom: 10.h, end: 5.w),
                                        controller: fNameController,
                                        enabled: true,
                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
                                            return '⚠️ الرجاء إدخال اسمك الاول';
                                          }
                                          return null;
                                        },
                                        prefixIcon: CustomText(
                                            text: "الاسم الاول :",
                                            color: const Color(0xFF7C7D7E),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400),
                                        borderColor: const Color(0xFFE1E1E1)),
                                  ),
                                  Expanded(
                                    child: CustomTextFormField(
                                        borderRadius: 30.r,
                                        fillColor: Colors.white,
                                        padding: EdgeInsetsDirectional.only(
                                            bottom: 10.h, start: 5.w),
                                        controller: lNameController,
                                        enabled: true,
                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
                                            return '⚠️ الرجاء إدخال اسم العائلة';
                                          }
                                          return null;
                                        },
                                        prefixIcon: CustomText(
                                            text: "اسم العائلة :",
                                            color: const Color(0xFF7C7D7E),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400),
                                        borderColor: const Color(0xFFE1E1E1)),
                                  ),
                                ],
                              ),
                              if (AppCubit.get(context).accountType == 1)
                                CustomTextFormField(
                                  // text: "اسم المتجر:",
                                  controller: vendorNameController,
                                  borderColor: const Color(0xFFE1E1E1),
                                  hintText: " ",
                                  colorText: Colors.black,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return '⚠️ الرجاء إدخال اسم البائع';
                                    }
                                    return null;
                                  },
                                  prefixIcon: CustomText(
                                      text: "اسم المتجر :",
                                      color: const Color(0xFF7C7D7E),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400),
                                  hintColor: Colors.black,
                                  borderRadius: 30.r,
                                  fillColor: Colors.white,
                                  padding:
                                      EdgeInsetsDirectional.only(bottom: 10.h),
                                ),
                              CustomTextFormField(
                                  borderRadius: 30.r,
                                  fillColor: Colors.white,
                                  padding:
                                      EdgeInsetsDirectional.only(bottom: 10.h),
                                  controller: emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  enabled: true,
                                  validator: Validator.validateEmail,
                                  prefixIcon: CustomText(
                                      text: "البريد الاكتروني :",
                                      color: const Color(0xFF7C7D7E),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400),
                                  borderColor: const Color(0xFFE1E1E1)),
                              CustomTextFormField(
                                  borderRadius: 30.r,
                                  fillColor: Colors.white,
                                  enabled: true,
                                  controller: phoneController,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(9),
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  validator: Validator.validateMobile,
                                  prefixIcon: CustomText(
                                      text: "رقم الهاتف :",
                                      color: const Color(0xFF7C7D7E),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400),
                                  borderColor: const Color(0xFFE1E1E1),
                                  padding:
                                      EdgeInsetsDirectional.only(bottom: 10.h)),
                              CustomTextFormField(
                                  borderRadius: 30.r,
                                  fillColor: Colors.white,
                                  enabled: false,
                                  validator: (value) {
                                    if (value == null ||
                                        value.trim().isEmpty ||
                                        value.length < 10) {
                                      return '⚠️ الرجاء إدخال الرقم الوطني';
                                    }
                                    return null;
                                  },
                                  controller: nationalIdController,
                                  prefixIcon: CustomText(
                                      text: "الرقم الوطني:",
                                      color: const Color(0xFF7C7D7E),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400),
                                  borderColor: const Color(0xFFE1E1E1),
                                  padding: EdgeInsets.only(bottom: 10.h)),
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                            child: CustomDropDown(
                                          text: "الموقع:",
                                          hintText: cityController.text,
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
                                                cityController.text = val;
                                              }
                                            });
                                          },
                                          iconColor: Colors.black,
                                          borderColor: const Color(0xFFE1E1E1),
                                          fillColor: Colors.white,
                                          hintColor: Colors.black,
                                          colorText: Colors.black,
                                          borderRadius: 30.r,
                                          padding:
                                              EdgeInsets.only(bottom: 10.h),
                                          decoration: BoxDecoration(
                                              color: const Color(0xFF999999),
                                              border: Border.all(
                                                  color:
                                                      const Color(0xFF737373),
                                                  width: 1.w),
                                              borderRadius:
                                                  BorderRadius.circular(30.r)),
                                        )
                                            // child: CustomTextFormField(
                                            //     borderRadius: 30.r,
                                            //     fillColor: Colors.white,
                                            //     enabled: true,
                                            //     text: "العنوان :",
                                            //     inputFormatters: [
                                            //       FilteringTextInputFormatter
                                            //           .allow(RegExp(
                                            //               r'[\u0600-\u06FF\s]'))
                                            //     ],
                                            //     validator: (value) {
                                            //       if (value == null ||
                                            //           value.trim().isEmpty) {
                                            //         return '⚠️ الرجاء إدخال المحافظة';
                                            //       }
                                            //       return null;
                                            //     },
                                            //     controller: cityController,
                                            //     borderColor:
                                            //         const Color(0xFFE1E1E1),
                                            //     padding:
                                            //         EdgeInsetsDirectional.only(
                                            //             bottom: 10.h,
                                            //             end: 5.w))
                                            ),
                                        Expanded(
                                          child: CustomTextFormField(
                                              borderRadius: 30.r,
                                              fillColor: Colors.white,
                                              enabled: true,
                                              text: " ",
                                              validator: (value) {
                                                if (value == null ||
                                                    value.trim().isEmpty) {
                                                  return '⚠️ الرجاء إدخال المنطقة';
                                                }
                                                return null;
                                              },
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .allow(RegExp(
                                                        r'[\u0600-\u06FF\s]'))
                                              ],
                                              controller: areaController,
                                              borderColor:
                                                  const Color(0xFFE1E1E1),
                                              padding:
                                                  EdgeInsetsDirectional.only(
                                                      bottom: 10.h,
                                                      start: 5.w)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 5.w)
                                ],
                              ),
                              if (AppCubit.get(context).accountType == 3)
                                Column(
                                  children: [
                                    CustomTextFormField(
                                        borderRadius: 30.r,
                                        fillColor: Colors.white,
                                        enabled: true,
                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
                                            return '⚠️ الرجاء إدخال مكان العمل';
                                          }
                                          return null;
                                        },
                                        controller: workPlaceController,
                                        prefixIcon: CustomText(
                                            text: "مكان العمل :",
                                            color: const Color(0xFF7C7D7E),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400),
                                        borderColor: const Color(0xFFE1E1E1),
                                        padding: EdgeInsets.only(bottom: 10.h)),
                                    Row(
                                      children: [
                                        CustomText(
                                            text: "نوع السياره :",
                                            color: Colors.black,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w900),
                                        Expanded(
                                          child: InkWell(
                                              onTap: () {
                                                setState(() {
                                                  vehicleTypeController.text =
                                                      "car";
                                                });
                                              },
                                              child: Container(
                                                height: 45.h,
                                                width: 45.w,
                                                margin:
                                                    EdgeInsetsDirectional.only(
                                                        start: 15.w),
                                                decoration: BoxDecoration(
                                                  color: vehicleTypeController
                                                              .text ==
                                                          "car"
                                                      ? ColorManager.blueColor
                                                      : Colors.white,
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                      color: ColorManager
                                                          .blueColor,
                                                      width: 1.w),
                                                  boxShadow: [
                                                    if (vehicleTypeController
                                                            .text ==
                                                        "car")
                                                      BoxShadow(
                                                          color: ColorManager
                                                              .blueColor
                                                              .withOpacity(0.4),
                                                          blurRadius: 8,
                                                          offset: const Offset(
                                                              0, 2)),
                                                  ],
                                                ),
                                                child: Center(
                                                    child: Image.asset(
                                                        "assets/images/car.png")),
                                              )),
                                        ),
                                        if (AppCubit.get(context).accountType !=
                                            3)
                                          InkWell(
                                              onTap: () {
                                                setState(() =>
                                                    vehicleTypeController.text =
                                                        "carOrSkoter");
                                              },
                                              child: Container(
                                                height: 45.h,
                                                width: 70.w,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: 10.w),
                                                decoration: BoxDecoration(
                                                  color: vehicleTypeController
                                                              .text ==
                                                          "carOrSkoter"
                                                      ? ColorManager.blueColor
                                                      : Colors.white,
                                                  border: Border.all(
                                                      color: ColorManager
                                                          .blueColor,
                                                      width: 1.w),
                                                  boxShadow: [
                                                    if (vehicleTypeController
                                                            .text ==
                                                        "carOrSkoter")
                                                      BoxShadow(
                                                          color: ColorManager
                                                              .blueColor
                                                              .withOpacity(0.4),
                                                          blurRadius: 8,
                                                          offset: const Offset(
                                                              0, 2))
                                                  ],
                                                ),
                                                child: Center(
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Image.asset(
                                                          "assets/images/car.png"),
                                                      SizedBox(width: 3.w),
                                                      Image.asset(
                                                          "assets/images/bisclet.png")
                                                    ],
                                                  ),
                                                ),
                                              )),
                                        Expanded(
                                            child: InkWell(
                                          onTap: () {
                                            setState(() => vehicleTypeController
                                                .text = "scooter");
                                          },
                                          child: Container(
                                              height: 45.h,
                                              width: 45.w,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: vehicleTypeController
                                                            .text ==
                                                        "scooter"
                                                    ? ColorManager.blueColor
                                                    : Colors.white,
                                                border: Border.all(
                                                    color:
                                                        ColorManager.blueColor,
                                                    width: 1.w),
                                                boxShadow: [
                                                  if (vehicleTypeController
                                                          .text ==
                                                      "scooter")
                                                    BoxShadow(
                                                        color: ColorManager
                                                            .blueColor
                                                            .withOpacity(0.4),
                                                        blurRadius: 8,
                                                        offset:
                                                            const Offset(0, 2))
                                                ],
                                              ),
                                              child: Center(
                                                  child: Image.asset(
                                                      "assets/images/bisclet.png"))),
                                        )),
                                        Expanded(
                                            child: InkWell(
                                          onTap: () {
                                            setState(() => vehicleTypeController
                                                .text = "van");
                                          },
                                          child: Container(
                                              height: 45.h,
                                              width: 45.w,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: vehicleTypeController
                                                            .text ==
                                                        "van"
                                                    ? ColorManager.blueColor
                                                    : Colors.white,
                                                border: Border.all(
                                                    color:
                                                        ColorManager.blueColor,
                                                    width: 1.w),
                                                boxShadow: [
                                                  if (vehicleTypeController
                                                          .text ==
                                                      "van")
                                                    BoxShadow(
                                                        color: ColorManager
                                                            .blueColor
                                                            .withOpacity(0.4),
                                                        blurRadius: 8,
                                                        offset:
                                                            const Offset(0, 2))
                                                ],
                                              ),
                                              child: Center(
                                                  child: Image.asset(
                                                      "assets/images/big_car.png"))),
                                        ))
                                      ],
                                    ),
                                    SizedBox(height: 10.h),
                                    CustomTextFormField(
                                        borderRadius: 30.r,
                                        fillColor: Colors.white,
                                        enabled: true,
                                        controller: vehiclePlateController,
                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
                                            return '⚠️ الرجاء إدخال رقم اللوحة';
                                          }
                                          return null;
                                        },
                                        prefixIcon: CustomText(
                                            text: "رقم اللوحة:",
                                            color: const Color(0xFF7C7D7E),
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400),
                                        borderColor: const Color(0xFFE1E1E1),
                                        padding: EdgeInsets.only(bottom: 10.h)),
                                    Row(
                                      children: [
                                        Expanded(
                                            child: GestureDetector(
                                                onTap: () => pickImage((f) {
                                                      setState(() {
                                                        licenseImage = f;
                                                      });
                                                    }),
                                                child: CustomTextFormField(
                                                    text:
                                                        "رفع صورة رخصة القيادة",
                                                    borderColor:
                                                        Colors.transparent,
                                                    hintText: "",
                                                    validator: (value) {
                                                      if ((licenseImage ==
                                                                  null ||
                                                              licenseImage
                                                                  .toString()
                                                                  .isEmpty) &&
                                                          (license_image ==
                                                                  null ||
                                                              license_image
                                                                  .toString()
                                                                  .isEmpty)) {
                                                        return 'الرجاء رفع رخصة القيادة';
                                                      }
                                                      return null;
                                                    },
                                                    colorText:
                                                        ColorManager.blackColor,
                                                    weightText: FontWeight.w500,
                                                    padding: EdgeInsets.only(
                                                        bottom: 10.h),
                                                    hintColor: Colors.white,
                                                    enabled: false,
                                                    suffixIcon: licenseImage
                                                            .toString()
                                                            .contains(
                                                                "data/user/0/com.metafortech.clickexpress/")
                                                        ? Center(
                                                            child: Image.file(
                                                                licenseImage!,
                                                                fit: BoxFit
                                                                    .cover,
                                                                height: 50.h,
                                                                width: 50.w))
                                                        : (license_image !=
                                                                    null &&
                                                                license_image !=
                                                                    "")
                                                            ? Center(
                                                                child: CachedNetworkImage(
                                                                    errorWidget: (context,
                                                                            url,
                                                                            error) =>
                                                                        Center(child: Icon(Icons.error)),
                                                                    imageUrl: license_image!,
                                                                    fit: BoxFit.cover,
                                                                    height: 50.h,
                                                                    width: 50.w))
                                                            : const Icon(Icons.camera_alt_outlined),
                                                    fillColor: const Color(0xFFE5E5E5)))),
                                        SizedBox(width: 10.w),
                                        Expanded(
                                            child: GestureDetector(
                                                onTap: () => pickImage((f) {
                                                      setState(() {
                                                        carImage = f;
                                                      });
                                                    }),
                                                child: CustomTextFormField(
                                                    text:
                                                        "رفع صورة رخصة المركبة",
                                                    borderColor:
                                                        Colors.transparent,
                                                    hintText: "",
                                                    validator: (value) {
                                                      if ((carImage == null ||
                                                              carImage
                                                                  .toString()
                                                                  .isEmpty) &&
                                                          (car_image == null ||
                                                              car_image
                                                                  .toString()
                                                                  .isEmpty)) {
                                                        return 'الرجاء رفع رخصة المركبة';
                                                      }
                                                      return null;
                                                    },
                                                    colorText:
                                                        ColorManager.blackColor,
                                                    weightText: FontWeight.w500,
                                                    padding: EdgeInsets.only(
                                                        bottom: 10.h),
                                                    hintColor: Colors.white,
                                                    enabled: false,
                                                    suffixIcon: carImage
                                                            .toString()
                                                            .contains(
                                                                "data/user/0/com.metafortech.clickexpress/")
                                                        ? Center(
                                                            child: Image.file(
                                                                carImage!,
                                                                fit: BoxFit
                                                                    .cover,
                                                                height: 50.h,
                                                                width: 50.w))
                                                        : (car_image != null &&
                                                                car_image != "")
                                                            ? Center(
                                                                child: CachedNetworkImage(
                                                                    errorWidget: (context,
                                                                            url,
                                                                            error) =>
                                                                        Center(
                                                                            child:
                                                                                Icon(Icons.error)),
                                                                    imageUrl: car_image!,
                                                                    fit: BoxFit.cover,
                                                                    height: 50.h,
                                                                    width: 50.w))
                                                            : const Icon(Icons.camera_alt_outlined),
                                                    fillColor: const Color(0xFFE5E5E5)))),
                                      ],
                                    )
                                  ],
                                ),
                              SizedBox(height: 20.h),
                              state is UpdateLoading
                                  ? Center(
                                      child: CircularProgressIndicator(
                                          color: ColorManager.blueColor))
                                  : CustomButton(
                                      text: "تعديل",
                                      vertical: 15.h,
                                      onTap: () {
                                        if (_formKey.currentState!.validate()) {
                                          authCubit.updateProfile(
                                              firstName: fNameController.text,
                                              lastName: lNameController.text,
                                              city: cityController.text,
                                              phone: phoneController.text,
                                              area: areaController.text,
                                              nationalId:
                                                  nationalIdController.text,
                                              email: emailController.text,
                                              vehicleType:
                                                  vehicleTypeController.text,
                                              vehiclePlate:
                                                  vehiclePlateController.text,
                                              workPlace:
                                                  workPlaceController.text,
                                              licenseImage: licenseImage,
                                              carImage: carImage,
                                              imagePath:
                                                  AppCubit.get(context).image !=
                                                          null
                                                      ? image
                                                      : null);
                                        }
                                      },
                                    ),
                              SizedBox(height: 20.h)
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
