part of '../view.dart';

// ignore: must_be_immutable
class CustomReceipt extends StatefulWidget {
  CustomReceipt(this.title, this.fontWeight, this.index,
      {super.key,
      this.fontSize,
      this.phoneController,
      this.city2Controller,
      this.onProfileUsed,
      this.latitude,
      this.longitude,
      this.phone2Controller,
      this.code,
      this.onLocationPicked,
      this.cityController,
      this.areaController});
  int? index;
  String? title;
  double? fontSize;
  FontWeight? fontWeight;
  final TextEditingController? phoneController;
  final TextEditingController? phone2Controller;
  final TextEditingController? cityController;
  final TextEditingController? city2Controller;
  final TextEditingController? areaController;
  double? latitude;
  double? longitude;
  final Function(double lat, double lng)? onLocationPicked;
  final TextEditingController? code;
  final Function()? onProfileUsed;

  @override
  State<CustomReceipt> createState() => _CustomReceiptState();
}

class _CustomReceiptState extends State<CustomReceipt> {
  bool? value = false;
  bool? value2 = false;

  Future<bool> ensureLocationEnabled(BuildContext context) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      await Future.delayed(const Duration(seconds: 2));
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return false;
      }
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  final String countryISO = "JO";

  final TextEditingController _countryController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: widget.title == "استخدام بيانات المرسل المسجلة"
                    ? EdgeInsets.symmetric(horizontal: 5.w)
                    : EdgeInsets.zero,
                decoration: widget.title == "استخدام بيانات المرسل المسجلة"
                    ? BoxDecoration(
                        borderRadius: BorderRadius.circular(15.r),
                        border: Border.all(
                            color: const Color(0xFF1DCEBA), width: 1.w),
                        color: const Color(0xFF1DCEBA).withOpacity(.23))
                    : BoxDecoration(),
                child: Row(
                  children: [
                    CustomText(
                        text: widget.title,
                        color: ColorManager.blackColor,
                        fontSize: widget.fontSize ?? 14.sp,
                        fontWeight: widget.fontWeight ?? FontWeight.w700),
                    if (widget.index == 0)
                      Transform.scale(
                        scale: .6,
                        alignment: AlignmentDirectional.center,
                        child: Switch(
                          value: value!,
                          inactiveThumbColor: Colors.grey[800],
                          inactiveTrackColor:
                              const Color(0xFFD7D7D7).withOpacity(.50),
                          activeTrackColor:
                              const Color(0xFFD7D7D7).withOpacity(.50),
                          trackOutlineColor:
                              const WidgetStatePropertyAll(Colors.transparent),
                          activeColor: const Color(0xFFC51414),
                          onChanged: (v) async {
                            setState(() => value = v);

                            if (value == true) {
                              setState(() {
                                widget.cityController!.text = authCubit
                                        .getUserDataModel!
                                        .data!
                                        .profile!
                                        .city ??
                                    '';
                                widget.city2Controller!.text = authCubit
                                        .getUserDataModel!
                                        .data!
                                        .profile!
                                        .city ??
                                    '';
                                // if (AppCubit.get(context).accountType != 3 &&
                                //     AppCubit.get(context).accountType != 2 &&
                                //     AppCubit.get(context).accountType != 1 &&
                                //     AppCubit.get(context).accountType != 0) {
                                widget.areaController!.text = authCubit
                                        .getUserDataModel!
                                        .data!
                                        .profile!
                                        .area ??
                                    '';
                                // }
                                widget.phoneController!.text = (authCubit
                                            .getUserDataModel!.data!.phone!
                                            .startsWith('0')
                                        ? authCubit
                                            .getUserDataModel!.data!.phone!
                                            .substring(1)
                                        : authCubit
                                            .getUserDataModel!.data!.phone) ??
                                    '';

                                // if (AppCubit.get(context).accountType == 3 ||
                                //     AppCubit.get(context).accountType == 2 ||
                                //     AppCubit.get(context).accountType == 1 ||
                                //     AppCubit.get(context).accountType == 0) {
                                  widget.phone2Controller!.text = (authCubit
                                              .getUserDataModel!.data!.phone!
                                              .startsWith('0')
                                          ? authCubit
                                              .getUserDataModel!.data!.phone!
                                              .substring(1)
                                          : authCubit
                                              .getUserDataModel!.data!.phone) ??
                                      '';
                                // }
                                setState(() => value = true);
                                widget.onProfileUsed?.call();
                              });
                              // bool allowed =
                              //     await ensureLocationEnabled(context);
                              // if (allowed) {
                              //   final position =
                              //       await Geolocator.getCurrentPosition(
                              //     desiredAccuracy: LocationAccuracy.high,
                              //   );
                              //   if (widget.onLocationPicked != null) {
                              //     setState(() {
                              //       widget.onLocationPicked!(
                              //           position.latitude, position.longitude);
                              //       widget.latitude = position.latitude;
                              //       widget.longitude = position.longitude;
                              //     });
                              //   }
                              // } else {
                              //   setState(() => value = false);
                              // }
                            } else {
                              setState(() {
                                widget.latitude = null;
                                widget.longitude = null;
                                widget.cityController!.clear();
                                widget.city2Controller!.clear();
                                // if (AppCubit.get(context).accountType != 3 &&
                                //     AppCubit.get(context).accountType != 2 &&
                                //     AppCubit.get(context).accountType != 1 &&
                                //     AppCubit.get(context).accountType != 0) {
                                widget.areaController!.clear();
                                // }
                                widget.phoneController!.clear();
                                widget.phone2Controller!.clear();
                                widget.onProfileUsed?.call();
                              });
                            }
                          },
                        ),
                      ),
                    if (widget.title == "من")
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15.r),
                            border: Border.all(
                                color: const Color(0xFF1DCEBA), width: 1.w),
                            color: const Color(0xFF1DCEBA).withOpacity(.23)),
                        child: Center(
                          child: CustomText(
                              text: "استخدام البيانات المخزنه في التطبيق",
                              color: ColorManager.blackColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                  ],
                ),
              ),
              if (widget.index == 1 &&
                  AppCubit.get(context).accountType != 3 &&
                  AppCubit.get(context).accountType != 2 &&
                  AppCubit.get(context).accountType != 1 &&
                  AppCubit.get(context).accountType != 0)
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    margin: EdgeInsetsDirectional.symmetric(horizontal: 10.w),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.r),
                        border: Border.all(
                            color: const Color(0xFF1DCEBA), width: 1.w),
                        color: const Color(0xFF1DCEBA).withOpacity(.23)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 35.w,
                          child: Transform.scale(
                            scale: .6,
                            alignment: AlignmentDirectional.centerStart,
                            child: Switch(
                              value: value2!,
                              inactiveThumbColor: Colors.grey[800],
                              inactiveTrackColor:
                                  const Color(0xFFD7D7D7).withOpacity(.50),
                              focusColor:
                                  const Color(0xFFD7D7D7).withOpacity(.50),
                              trackOutlineColor: const WidgetStatePropertyAll(
                                  Colors.transparent),
                              activeColor: const Color(0xFFC51414),
                              onChanged: (v) async {
                                setState(() => value2 = v);

                                if (value2 == true) {
                                  bool allowed =
                                      await ensureLocationEnabled(context);
                                  if (allowed) {
                                    final position =
                                        await Geolocator.getCurrentPosition(
                                            desiredAccuracy:
                                                LocationAccuracy.high);
                                    if (widget.onLocationPicked != null) {}

                                    await widget.onLocationPicked!(
                                        position == null
                                            ? authCubit.lat!
                                            : position.latitude,
                                        position == null
                                            ? authCubit.lng!
                                            : position.longitude);
                                    setState(() {
                                      widget.latitude = position == null
                                          ? authCubit.lat!
                                          : position.latitude;
                                      widget.longitude = position == null
                                          ? authCubit.lng!
                                          : position.longitude;
                                      widget.onProfileUsed?.call();
                                    });
                                  } else {
                                    setState(() => value2 = false);
                                  }
                                } else {
                                  setState(() {
                                    widget.latitude = null;
                                    widget.longitude = null;
                                    widget.onProfileUsed?.call();
                                  });
                                }
                              },
                            ),
                          ),
                        ),
                        CustomText(
                            text: "بدون تحديد\nموقع",
                            color: ColorManager.blackColor,
                            align: TextAlign.center,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600),
                      ],
                    ),
                  ),
                ),
              if (AppCubit.get(context).accountType != 3 &&
                  AppCubit.get(context).accountType != 2 &&
                  AppCubit.get(context).accountType != 1 &&
                  AppCubit.get(context).accountType != 0)
                InkWell(
                  onTap: () async {
                    bool allowed = await ensureLocationEnabled(context);
                    if (!allowed) {
                      Future.delayed(const Duration(seconds: 3), () async {
                        bool rechecked =
                            await Geolocator.isLocationServiceEnabled();
                        if (rechecked) {
                          final LatLng? result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const PickLocationScreen()),
                          );
                          if (result != null) {
                            setState(() {
                              widget.latitude = result.latitude;
                              widget.longitude = result.longitude;
                            });
                            if (widget.onLocationPicked != null) {
                              widget.onLocationPicked!(
                                  result == null
                                      ? authCubit.lat!
                                      : result.latitude,
                                  result == null
                                      ? authCubit.lng!
                                      : result.longitude);
                            }
                          }
                        }
                      });
                      return;
                    }
                    final LatLng? result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const PickLocationScreen()),
                    );
                    if (result != null) {
                      setState(() {
                        widget.latitude = result.latitude;
                        widget.longitude = result.longitude;
                      });
                      if (widget.onLocationPicked != null) {
                        widget.onLocationPicked!(
                            result == null ? authCubit.lat! : result.latitude,
                            result == null ? authCubit.lng! : result.longitude);
                      }
                    }
                  },
                  child: Container(
                    padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 5.w, vertical: 5.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.r),
                        border: Border.all(
                            color: const Color(0xFF1DCEBA), width: 1.w),
                        color: const Color(0xFF1DCEBA).withOpacity(.23)),
                    child: Center(
                      child: Row(
                        children: [
                          Image.asset("assets/images/map.png"),
                          SizedBox(width: 5),
                          CustomText(
                              text: "حدد على\nالخريطة",
                              color: ColorManager.brawnColor,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600),
                        ],
                      ),
                    ),
                  ),
                )
            ],
          ),
          SizedBox(height: 20.h),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                      width: 70.w,
                      child: CustomText(
                          text: "المحافظة",
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w400,
                          color: ColorManager.brawnColor)),
                  SizedBox(width: 20.w),
                  Expanded(
                      child: CustomDropDown(
                          types: citiesOrders,
                          onChanged: (val) {
                            setState(() {
                              widget.cityController!.text = val;
                            });
                          },
                          validator: (value) {
                            if (widget.cityController!.text.isEmpty) {
                              return '⚠️ الرجاء إدخال المحافظة';
                            }
                            return null;
                          },
                          iconColor: Colors.black,
                          hintText: widget.cityController!.text ?? "",
                          padding: EdgeInsets.only(bottom: 10.h),
                          borderColor: Colors.black.withOpacity(.25),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15.r),
                            border: Border.all(
                                color: Colors.black.withOpacity(.25)),
                          )))
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                      width: 70.w,
                      child: CustomText(
                          text: "المنطقة/الشارع",
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w400,
                          color: ColorManager.brawnColor)),
                  SizedBox(width: 10.w),
                  InkWell(
                      onTap: () {
                        setState(() {
                          widget.areaController?.clear();
                          widget.areaController == null;
                        });
                      },
                      child: Image.asset("assets/images/remove.png",
                          height: 40.h)),
                  Expanded(
                      child: CustomTextFormField(
                          hintText: "",
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return '⚠️ الرجاء إدخال المنطقة';
                            }
                            return null;
                          },
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'[\u0600-\u06FF\s]'))
                          ],
                          controller: widget.areaController,
                          padding: EdgeInsets.only(bottom: 10.h),
                          fillColor: Colors.white,
                          borderColor: ColorManager.greyColor.withOpacity(.5),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(
                                  color: const Color(0xFFF6F6F6), width: 1.w),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(.12),
                                    offset: const Offset(0, 2),
                                    spreadRadius: 1)
                              ])))
                ],
              ),
              // if ((AppCubit.get(context).accountType == 3 ||
              //         AppCubit.get(context).accountType == 2 ||
              //         AppCubit.get(context).accountType == 1 ||
              //         AppCubit.get(context).accountType == 0) &&
              if (widget.index == 1) SizedBox(height: 20.h),
              // if ((AppCubit.get(context).accountType == 3 ||
              //         AppCubit.get(context).accountType == 2 ||
              //         AppCubit.get(context).accountType == 1 ||
              //         AppCubit.get(context).accountType == 0) &&
              if (widget.index == 1)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                        width: 70.w,
                        child: CustomText(
                            text: "هاتف (المرسل)",
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w400,
                            color: ColorManager.brawnColor)),
                    InkWell(
                        onTap: () {
                          setState(() {
                            widget.phoneController?.clear();
                            widget.phoneController == null;
                          });
                        },
                        child: Image.asset("assets/images/remove.png",
                            height: 40.h)),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: CustomTextFormField(
                                hintText: "",
                                validator: Validator.validateMobile,
                                borderColor:
                                    ColorManager.greyColor.withOpacity(.5),
                                controller: widget.phoneController,
                                fillColor: Colors.white,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8.r),
                                    border: Border.all(
                                        color: const Color(0xFFF6F6F6),
                                        width: 1.w),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.black.withOpacity(.12),
                                          offset: const Offset(0, 2),
                                          spreadRadius: 1)
                                    ]),
                                textDirection: TextDirection.ltr,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(9),
                                  FilteringTextInputFormatter.digitsOnly
                                ]),
                          ),
                          SizedBox(width: 3.w),
                          Container(
                            width: 100.w,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15.r),
                                border: Border.all(
                                    color:
                                        ColorManager.greyColor.withOpacity(.5),
                                    width: 1.w)),
                            child: Directionality(
                              textDirection: TextDirection.ltr,
                              child: CountryCodePicker(
                                  padding: EdgeInsets.zero,
                                  margin: EdgeInsets.zero,
                                  onChanged: (country) {
                                    _countryController.text =
                                        country.name ?? '';
                                    widget.code!.text = country.dialCode!;
                                  },
                                  initialSelection: countryISO,
                                  showFlag: true,
                                  flagWidth: 30.w,
                                  flagDecoration: const ShapeDecoration(
                                      shape: CircleBorder()),
                                  showDropDownButton: false,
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
                        ],
                      ),
                    )
                  ],
                ),
              // if (AppCubit.get(context).accountType == 0 ||
              //     AppCubit.get(context).accountType == 1 ||
              //     AppCubit.get(context).accountType == 2 ||
              //     AppCubit.get(context).accountType == 3)
              if (widget.index == 1)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                        width: 70.w,
                        child: CustomText(
                            text: "هاتف (المستلم)",
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w400,
                            color: ColorManager.brawnColor)),
                    InkWell(
                        onTap: () {
                          setState(() {
                            widget.phone2Controller?.clear();
                            widget.phone2Controller == null;
                          });
                        },
                        child: Image.asset("assets/images/remove.png",
                            height: 40.h)),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: CustomTextFormField(
                                hintText: "",
                                validator: Validator.validateMobile,
                                borderColor:
                                    ColorManager.greyColor.withOpacity(.5),
                                controller: widget.phone2Controller,
                                fillColor: Colors.white,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8.r),
                                    border: Border.all(
                                        color: const Color(0xFFF6F6F6),
                                        width: 1.w),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.black.withOpacity(.12),
                                          offset: const Offset(0, 2),
                                          spreadRadius: 1)
                                    ]),
                                textDirection: TextDirection.ltr,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(9),
                                  FilteringTextInputFormatter.digitsOnly
                                ]),
                          ),
                          SizedBox(width: 3.w),
                          Container(
                            width: 100.w,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15.r),
                                border: Border.all(
                                    color:
                                        ColorManager.greyColor.withOpacity(.5),
                                    width: 1.w)),
                            child: Directionality(
                              textDirection: TextDirection.ltr,
                              child: CountryCodePicker(
                                  padding: EdgeInsets.zero,
                                  margin: EdgeInsetsDirectional.zero,
                                  onChanged: (country) {
                                    _countryController.text =
                                        country.name ?? '';
                                    widget.code!.text = country.dialCode!;
                                  },
                                  initialSelection: countryISO,
                                  showFlag: true,
                                  flagWidth: 30.w,
                                  flagDecoration: const ShapeDecoration(
                                      shape: CircleBorder()),
                                  showDropDownButton: false,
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
                        ],
                      ),
                    )
                  ],
                ),
            ],
          )
        ],
      ),
    );
  }
}
