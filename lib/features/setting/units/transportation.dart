part of '../view.dart';

class Transportation extends StatefulWidget {
  const Transportation({
    super.key,
    this.vehicleType,
    this.notesController,
    this.priceController,
    this.onVehicleTypeChanged,
    this.onImageChanged,
    this.image,
  });

  final String? vehicleType;
  final image;
  final TextEditingController? notesController;
  final TextEditingController? priceController;
  final Function(String)? onVehicleTypeChanged;
  final Function(File)? onImageChanged;

  @override
  State<Transportation> createState() => _TransportationState();
}

class _TransportationState extends State<Transportation> {
  int? selectedIndex = 0;
  var image;
  final picker = ImagePicker();
  Future<void> pickImage() async {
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
                  setState(() {
                    widget.image == null;
                    image = File(picked.path);
                  });
                  widget.onImageChanged?.call(File(picked.path));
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
                  setState(() {
                    widget.image == null;
                    image = File(picked.path);
                  });
                  widget.onImageChanged?.call(File(picked.path));
                }
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  bool? value = false;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = context.watch<AppCubit>();
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              StatefulBuilder(
                builder: (context, setState) {
                  if (widget.vehicleType == "car") selectedIndex = 0;
                  if (widget.vehicleType == "carOrSkoter") selectedIndex = 1;
                  if (widget.vehicleType == "van") selectedIndex = 2;
                  if (widget.vehicleType == "scooter") selectedIndex = 3;
                  return Row(
                    children: [
                      CustomText(
                          text: "( وسيله النقل )",
                          color: Colors.black,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w900),
                      InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = 1;
                            widget.vehicleType == "carOrSkoter";
                          });
                          widget.onVehicleTypeChanged?.call("carOrSkoter");
                        },
                        child: Container(
                          height: 45.h,
                          width: 70.w,
                          margin:
                          EdgeInsetsDirectional.only(start: 15.w, end: 6.w),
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
                                    offset: const Offset(0, 2)),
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
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = 0;
                            widget.vehicleType == "car";
                          });
                          widget.onVehicleTypeChanged?.call("car");
                        },
                        child: Container(
                          height: 45.h,
                          width: 45.w,
                          margin:
                              EdgeInsetsDirectional.symmetric(horizontal: 6.w),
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
                                  offset: const Offset(0, 2),
                                ),
                            ],
                          ),
                          child: Center(
                              child: Image.asset("assets/images/car.png")),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = 3;
                            widget.vehicleType == "scooter";
                          });
                          widget.onVehicleTypeChanged?.call("scooter");
                        },
                        child: Container(
                          height: 45.h,
                          width: 45.w,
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
                              child: Image.asset("assets/images/bisclet.png")),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = 2;
                            widget.vehicleType == "van";
                          });
                          widget.onVehicleTypeChanged?.call("van");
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
                                    offset: const Offset(0, 2)),
                            ],
                          ),
                          child: Center(
                            child: Image.asset("assets/images/big_car.png"),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                            text: "قيمة الطرد",
                            color: ColorManager.brawnColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w900),
                        SizedBox(width: 5.w),
                        Expanded(
                          child: CustomTextFormField(
                            controller: widget.priceController,
                            validator: (value) {
                              if (widget.priceController!.text.isEmpty) {
                                return 'أدخل قيمة الطرد';
                              }
                              return null;
                            },
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'^\d*\.?\d*'))
                            ],
                            fillColor: const Color(0xFF1DCEBA).withOpacity(.23),
                            borderColor: const Color(0xFF1DCEBA),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                            text: "سعر التوصيل",
                            color: ColorManager.brawnColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w900),
                        SizedBox(width: 5.w),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              OrdersCubit.get(context).deliveryPricing(
                                  selectedIndex == 2 ? "van" : null);
                              MagicRouter.navigateTo(
                                  context, const PricingTable());
                            },
                            child: CustomTextFormField(
                                enabled: false,
                                validator: (value) {
                                  if (cubit.price == null ||
                                      cubit.price!.isEmpty) {
                                    return 'أدخل السعر';
                                  }
                                  return null;
                                },
                                controller: cubit.priceController,
                                fillColor:
                                    const Color(0xFF1DCEBA).withOpacity(.23),
                                borderColor: const Color(0xFF1DCEBA)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(
                    start: 20.w, top: 10.h, bottom: 20.h),
                child: Column(
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                              text: "ملاحظات التوصيل",
                              color: ColorManager.brawnColor,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600),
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
                              trackOutlineColor: const WidgetStatePropertyAll(
                                  Colors.transparent),
                              activeColor: const Color(0xFFC51414),
                              onChanged: (v) async {
                                setState(() => value = v);

                                if (value == true) {
                                  widget.notesController!.text =
                                      "حقيبه حافظه الطعام مطلوب توفرها مع الكابتن";
                                } else {
                                  setState(() {
                                    widget.notesController!.clear();
                                  });
                                }
                              },
                            ),
                          ),
                          InkWell(
                            onTap: () async {
                              pickImage();
                            },
                            child: widget.image.toString().contains("https:")
                                ? Container(
                                    height: 40.h,
                                    width: 40.w,
                                    decoration: BoxDecoration(
                                        color: ColorManager.primaryColor,
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                            image: CachedNetworkImageProvider(
                                                widget.image!,
                                                errorListener: (p0) => Center(
                                                    child: Icon(
                                                        Icons.person_outline,
                                                        color: Colors.white,
                                                        size: 30.w))),
                                            fit: BoxFit.cover)),
                                  )
                                : image != null
                                    ? Container(
                                        height: 40.h,
                                        width: 40.w,
                                        decoration: BoxDecoration(
                                            color: ColorManager.primaryColor,
                                            shape: BoxShape.circle,
                                            image: DecorationImage(
                                                image: FileImage(image),
                                                fit: BoxFit.cover)),
                                      )
                                    : Image.asset("assets/images/camera.png",
                                        height: 40.h,
                                        width: 40.w,
                                        fit: BoxFit.cover),
                          )
                        ]),
                    SizedBox(height: 10.h),
                    CustomTextFormField(
                      hintText: "  إضافة ملاحظات للسائق. . . . ",
                      fillColor: Colors.white,
                      controller: widget.notesController,
                      maxLines: 3,
                      borderColor: Colors.black.withOpacity(.2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: Colors.black, width: 1.w),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.2),
                            offset: const Offset(0, 4),
                            spreadRadius: .3,
                            blurRadius: 0,
                          )
                        ],
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
