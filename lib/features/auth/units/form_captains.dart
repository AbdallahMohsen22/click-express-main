part of '../auth.dart';

class FormCaptains extends StatefulWidget {
  const FormCaptains(
      this.workPlaceController,
      this.vehicleTypeController,
      this.vehiclePlateController,
      this.onVehicleTypeChanged,
      this.licenseImage,
      this.profileImage,
      this.carImage,
      {super.key});

  final TextEditingController workPlaceController;
  final TextEditingController vehicleTypeController;
  final TextEditingController vehiclePlateController;

  final Function(File?) licenseImage;
  final Function(File?) carImage;
  final Function(File?) profileImage;
  final Function(String?) onVehicleTypeChanged;

  @override
  State<FormCaptains> createState() => _FormCaptainsState();
}

class _FormCaptainsState extends State<FormCaptains> {
  File? licenseImage;
  File? carImage;
  File? profileImage;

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

  int? selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFormField(
            text: "مكان العمل:",
            controller: widget.workPlaceController,
            borderColor: Colors.transparent,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return '⚠️ الرجاء إدخال مكان العمل';
              }
              return null;
            },
            hintText: "عمان",
            padding: EdgeInsets.only(bottom: 10.h),
            hintColor: Colors.white,
            fillColor: const Color(0xFF0EAD92).withOpacity(.91)),
        if (AppCubit.get(context).accountType == 3)
          Column(
            children: [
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
                          setState(() => selectedIndex = 0);
                          widget.onVehicleTypeChanged.call("car");
                        },
                        child: Container(
                          height: 45.h,
                          width: 45.w,
                          margin: EdgeInsetsDirectional.only(start: 15.w),
                          decoration: BoxDecoration(
                            color: selectedIndex == 0
                                ? ColorManager.blueColor
                                : Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: ColorManager.blueColor, width: 1.w),
                            boxShadow: [
                              if (selectedIndex == 0)
                                BoxShadow(
                                    color:
                                        ColorManager.blueColor.withOpacity(0.4),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2)),
                            ],
                          ),
                          child: Center(
                              child: Image.asset("assets/images/car.png")),
                        )),
                  ),
                  if (AppCubit.get(context).accountType != 3)
                    InkWell(
                        onTap: () {
                          setState(() => selectedIndex = 1);
                          widget.onVehicleTypeChanged.call("carOrSkoter");
                        },
                        child: Container(
                          height: 45.h,
                          width: 70.w,
                          margin: EdgeInsets.symmetric(horizontal: 6.w),
                          decoration: BoxDecoration(
                            color: selectedIndex == 1
                                ? ColorManager.blueColor
                                : Colors.white,
                            border: Border.all(
                                color: ColorManager.blueColor, width: 1.w),
                            boxShadow: [
                              if (selectedIndex == 1)
                                BoxShadow(
                                    color:
                                        ColorManager.blueColor.withOpacity(0.4),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2))
                            ],
                          ),
                          child: Center(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset("assets/images/car.png"),
                                SizedBox(width: 3.w),
                                Image.asset("assets/images/bisclet.png")
                              ],
                            ),
                          ),
                        )),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() => selectedIndex = 3);
                        widget.onVehicleTypeChanged.call("scooter");
                      },
                      child: Container(
                          height: 45.h,
                          width: 45.w,
                          margin: EdgeInsets.symmetric(horizontal: 6.w),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: selectedIndex == 3
                                ? ColorManager.blueColor
                                : Colors.white,
                            border: Border.all(
                                color: ColorManager.blueColor, width: 1.w),
                            boxShadow: [
                              if (selectedIndex == 3)
                                BoxShadow(
                                    color:
                                        ColorManager.blueColor.withOpacity(0.4),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2))
                            ],
                          ),
                          child: Center(
                              child: Image.asset("assets/images/bisclet.png"))),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() => selectedIndex = 2);
                        widget.onVehicleTypeChanged.call("van");
                      },
                      child: Container(
                          height: 45.h,
                          width: 45.w,
                          margin: EdgeInsets.symmetric(horizontal: 6.w),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: selectedIndex == 2
                                ? ColorManager.blueColor
                                : Colors.white,
                            border: Border.all(
                                color: ColorManager.blueColor, width: 1.w),
                            boxShadow: [
                              if (selectedIndex == 2)
                                BoxShadow(
                                    color:
                                        ColorManager.blueColor.withOpacity(0.4),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2))
                            ],
                          ),
                          child: Center(
                              child: Image.asset("assets/images/big_car.png"))),
                    ),
                  )
                ],
              ),
              CustomTextFormField(
                  text: "رقم اللوحة:",
                  controller: widget.vehiclePlateController,
                  borderColor: Colors.transparent,
                  hintText: "س ج125",
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return '⚠️ الرجاء إدخال رقم اللوحة';
                    }
                    return null;
                  },
                  padding: EdgeInsets.only(bottom: 10.h),
                  hintColor: Colors.white,
                  fillColor: const Color(0xFF0EAD92).withOpacity(.91)),
              Row(
                children: [
                  Expanded(
                      child: GestureDetector(
                          onTap: () => pickImage((f) {
                                licenseImage = f;
                                widget.licenseImage(f);
                              }),
                          child: CustomTextFormField(
                              text: "رفع صورة رخصة القيادة",
                              borderColor: Colors.transparent,
                              hintText: "",
                              validator: (value) {
                                if (licenseImage == null) {
                                  return 'الرجاء رفع صورة رخصة القيادة';
                                }
                                return null;
                              },
                              colorText: ColorManager.blackColor,
                              weightText: FontWeight.w500,
                              padding: EdgeInsets.only(bottom: 10.h),
                              hintColor: Colors.white,
                              enabled: false,
                              suffixIcon: licenseImage == null
                                  ? const Icon(Icons.camera_alt_outlined)
                                  : Center(
                                      child: Image.file(licenseImage!,
                                          fit: BoxFit.cover,
                                          height: 50.h,
                                          width: 50.w)),
                              fillColor: const Color(0xFFE5E5E5)))),
                  SizedBox(width: 10.w),
                  Expanded(
                      child: GestureDetector(
                          onTap: () => pickImage((f) {
                                carImage = f;
                                widget.carImage(f);
                              }),
                          child: CustomTextFormField(
                              text: "رفع صورة رخصة المركبة",
                              borderColor: Colors.transparent,
                              hintText: "",
                              validator: (value) {
                                if (carImage == null) {
                                  return 'الرجاء رفع صورة رخصة المركبة';
                                }
                                return null;
                              },
                              colorText: ColorManager.blackColor,
                              weightText: FontWeight.w500,
                              padding: EdgeInsets.only(bottom: 10.h),
                              hintColor: Colors.white,
                              enabled: false,
                              suffixIcon: carImage == null
                                  ? const Icon(Icons.camera_alt_outlined)
                                  : Center(
                                      child: Image.file(carImage!,
                                          fit: BoxFit.cover,
                                          height: 50.h,
                                          width: 50.w)),
                              fillColor: const Color(0xFFE5E5E5)))),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                      child: GestureDetector(
                          onTap: () => pickImage((f) {
                                profileImage = f;
                                widget.profileImage(f);
                              }),
                          child: CustomTextFormField(
                              text: "رفع الصورة الشخصية",
                              borderColor: Colors.transparent,
                              hintText: "",
                              validator: (value) {
                                if (carImage == null) {
                                  return 'الرجاء رفع الصورة الشخصية';
                                }
                                return null;
                              },
                              enabled: false,
                              colorText: ColorManager.blackColor,
                              weightText: FontWeight.w500,
                              padding: EdgeInsets.only(bottom: 10.h),
                              hintColor: Colors.white,
                              suffixIcon: profileImage == null
                                  ? const Icon(Icons.camera_alt_outlined)
                                  : Center(
                                      child: Image.file(profileImage!,
                                          fit: BoxFit.cover,
                                          height: 50.h,
                                          width: 50.w)),
                              fillColor: const Color(0xFFE5E5E5)))),
                  SizedBox(width: 10.w),
                  Expanded(
                      child: CustomTextFormField(
                          text: "رفع صورة رخصة المركبة",
                          borderColor: Colors.transparent,
                          hintText: "",
                          enabled: false,
                          colorText: Colors.transparent,
                          weightText: FontWeight.w500,
                          padding: EdgeInsets.only(bottom: 10.h),
                          hintColor: Colors.transparent,
                          suffixIcon: SizedBox(),
                          fillColor: Colors.transparent)),
                ],
              ),
            ],
          ),
      ],
    );
  }
}
