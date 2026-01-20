part of '../view.dart';

Map<String, String> splitPhone(String fullPhone) {
  fullPhone = fullPhone.replaceAll(RegExp(r'[^0-9+]'), '');

  if (!fullPhone.startsWith('+')) {
    return {"code": "", "phone": fullPhone};
  }

  final pattern = RegExp(r'^(\+\d{1,3})(0?\d{6,11})$');
  final match = pattern.firstMatch(fullPhone);
  if (match != null) {
    return {"code": match.group(1)!, "phone": match.group(2)!};
  }

  for (var codeLen = 1; codeLen <= 3; codeLen++) {
    final codeEnd = 1 + codeLen;
    if (fullPhone.length > codeEnd) {
      final code = fullPhone.substring(0, codeEnd);
      final phone = fullPhone.substring(codeEnd);
      if (phone.length >= 6 && phone.length <= 11) {
        return {"code": code, "phone": phone};
      }
    }
  }
  if (fullPhone.length > 4) {
    return {"code": fullPhone.substring(0, 4), "phone": fullPhone.substring(4)};
  }

  return {"code": fullPhone, "phone": ""};
}

class CreateOrder extends StatefulWidget {
  final DataOrder? existingOrder;
  const CreateOrder({super.key, this.existingOrder});

  @override
  State<CreateOrder> createState() => CreateOrderState();
}

class CreateOrderState extends State<CreateOrder> {
  final TextEditingController pickupPhoneController = TextEditingController();
  final TextEditingController pickupCityController = TextEditingController();
  final TextEditingController pickupAreaController = TextEditingController();
  double? pickupLatitude;
  double? pickupLongitude;

  final TextEditingController deliveryPhoneController = TextEditingController();
  final TextEditingController deliveryCityController = TextEditingController();
  final TextEditingController deliveryAreaController = TextEditingController();
  double? deliveryLatitude;
  double? deliveryLongitude;

  final TextEditingController notesController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  final String countryISO = "JO";

  String orderType = "package";
  String deliveryType = "instant";
  String vehicleType = "car";
  final TextEditingController code2 = TextEditingController();
  final TextEditingController code = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  var image;
  @override
  void initState() {
    super.initState();

    if (widget.existingOrder != null) {
      final order = widget.existingOrder!;

      pickupPhoneController.text =
          (splitPhone(order.pickupPhone!)["phone"]!.startsWith('0')
                  ? splitPhone(order.pickupPhone!)["phone"]!.substring(1)
                  : splitPhone(order.pickupPhone!)["phone"]) ??
              "";
      pickupCityController.text = order.pickupCity ?? "";
      pickupAreaController.text = order.pickupArea ?? "";
      pickupLatitude = double.parse(order.pickup_latitude ?? "0.0");
      pickupLongitude = double.parse(order.pickup_longitude ?? "0.0");
      code.text = splitPhone(order.pickupPhone!)["code"] ?? "";

      deliveryPhoneController.text =
          (splitPhone(order.deliveryPhone!)["phone"]!.startsWith('0')
                  ? splitPhone(order.deliveryPhone!)["phone"]!.substring(1)
                  : splitPhone(order.deliveryPhone!)["phone"]) ??
              "";
      deliveryCityController.text = order.deliveryCity ?? "";
      deliveryAreaController.text = order.deliveryArea ?? "";
      deliveryLatitude = double.parse(order.delivery_latitude ?? "0.0");
      deliveryLongitude = double.parse(order.delivery_longitude ?? "0.0");
      code.text = splitPhone(order.deliveryPhone!)["code"] ?? "";

      priceController.text = order.price?.toString() ?? "";
      AppCubit.get(context).priceController.text =
          order.delivery_fee?.toString() ?? "";
      AppCubit.get(context).price = order.delivery_fee?.toString() ?? "";
      notesController.text = order.notes ?? "";
      vehicleType = order.vehicle_type ?? "";
      image = order.package_image;
    }
  }

  @override
  Widget build(BuildContext context) {
    var cubit = context.watch<AppCubit>();
    return WillPopScope(
      onWillPop: () async {
        MagicRouter.navigateAndPopAll(AppLayout());
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: const SystemUiOverlayStyle(
                statusBarColor: Color(0xFF4B90BC),
                statusBarIconBrightness: Brightness.dark),
            leading: const SizedBox(),
            toolbarHeight: 0),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(
                  onPressed: () {
                    MagicRouter.navigateAndPopAll(AppLayout());
                  },
                  text: widget.existingOrder == null
                      ? "انشاء طلب جديد"
                      : "تعديل الطلب"),
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20.h),
                        if (AppCubit.get(context).accountType == 3 &&
                            AppCubit.get(context).accountType == 2 &&
                            AppCubit.get(context).accountType == 1 &&
                            AppCubit.get(context).accountType == 0)
                          CustomText(
                              text: "    معلومات المرسل",
                              color: ColorManager.brawnColor,
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold),
                        CustomReceipt(
                            (AppCubit.get(context).accountType == 3 ||
                                    AppCubit.get(context).accountType == 2 ||
                                    AppCubit.get(context).accountType == 1 ||
                                    AppCubit.get(context).accountType == 0)
                                ? "من"
                                : "",
                            (AppCubit.get(context).accountType == 3 ||
                                    AppCubit.get(context).accountType == 2 ||
                                    AppCubit.get(context).accountType == 1 ||
                                    AppCubit.get(context).accountType == 0)
                                ? FontWeight.bold
                                : FontWeight.w600,
                            0,
                            fontSize: (AppCubit.get(context).accountType == 3 ||
                                    AppCubit.get(context).accountType == 2 ||
                                    AppCubit.get(context).accountType == 1 ||
                                    AppCubit.get(context).accountType == 0)
                                ? 20.sp
                                : 14.sp,
                            code: code,
                            onProfileUsed: () => setState(() {}),
                            city2Controller: deliveryCityController,
                            phoneController: pickupPhoneController,
                            cityController: pickupCityController,
                            phone2Controller: deliveryPhoneController,
                            areaController: pickupAreaController,
                            onLocationPicked: (lat, lng) {
                              pickupLatitude = lat;
                              pickupLongitude = lng;
                            }),
                        Divider(
                            height: 10.h, color: Colors.black.withOpacity(.15)),
                        CustomReceipt(
                            (AppCubit.get(context).accountType == 3 ||
                                    AppCubit.get(context).accountType == 2 ||
                                    AppCubit.get(context).accountType == 1 ||
                                    AppCubit.get(context).accountType == 0)
                                ? "إلى"
                                : "معلومات المستلم",
                            FontWeight.bold,
                            1,
                            fontSize: 20.sp,
                            code: code2,
                            phone2Controller: deliveryPhoneController,
                            city2Controller: deliveryCityController,
                            phoneController: pickupPhoneController,
                            cityController: deliveryCityController,
                            areaController: deliveryAreaController,
                            onLocationPicked: (lat, lng) {
                          deliveryLatitude = lat;
                          deliveryLongitude = lng;
                        }),
                        Transportation(
                            vehicleType: vehicleType,
                            image: image,
                            onVehicleTypeChanged: (newType) {
                              setState(() {
                                vehicleType = newType;
                              });
                            },
                            onImageChanged: (newType) {
                              setState(() {
                                image = newType;
                              });
                            },
                            priceController: priceController,
                            notesController: notesController),
                        SizedBox(height: 20.h),
                        BlocConsumer<OrdersCubit, OrdersState>(
                          listener: (context, state) {},
                          builder: (context, state) {
                            return state is AddOrderLoading ||
                                    state is EditOrderLoading
                                ? Center(
                                    child: CircularProgressIndicator(
                                        color: ColorManager.blueColor))
                                : Center(
                                    child: CustomButton(
                                      width: .8.sw,
                                      margin: EdgeInsets.only(bottom: 20.h),
                                      text: widget.existingOrder == null
                                          ? "إنشاء الطلب"
                                          : "تعديل الطلب",
                                      vertical: 18.h,
                                      onTap: () {
                                        // print(pickupPhoneController.text);
                                        // print(deliveryPhoneController.text);
                                        if (_formKey.currentState!.validate()) {
                                          if (widget.existingOrder == null) {
                                            OrdersCubit.get(context).addOrder(
                                              orderType,
                                              deliveryType,
                                              priceController.text,
                                              cubit.priceController.text,
                                              pickupCityController.text,
                                              pickupAreaController.text,
                                              (code.text.isEmpty
                                                      ? "+962"
                                                      : code.text) +
                                                  (pickupPhoneController.text),
                                              deliveryCityController.text,
                                              deliveryAreaController.text,
                                              (code2.text.isEmpty
                                                      ? "+962"
                                                      : code2.text) +
                                                  (deliveryPhoneController
                                                      .text),
                                              vehicleType,
                                              (AppCubit.get(context)
                                                              .accountType ==
                                                          3 &&
                                                      AppCubit.get(context)
                                                              .accountType ==
                                                          2)
                                                  ? null
                                                  : pickupLatitude,
                                              (AppCubit.get(context)
                                                              .accountType ==
                                                          3 &&
                                                      AppCubit.get(context)
                                                              .accountType ==
                                                          2)
                                                  ? null
                                                  : pickupLongitude,
                                              (AppCubit.get(context)
                                                              .accountType ==
                                                          3 &&
                                                      AppCubit.get(context)
                                                              .accountType ==
                                                          2)
                                                  ? null
                                                  : deliveryLatitude,
                                              (AppCubit.get(context)
                                                              .accountType ==
                                                          3 &&
                                                      AppCubit.get(context)
                                                              .accountType ==
                                                          2)
                                                  ? null
                                                  : deliveryLongitude,
                                              notesController.text,
                                              image,
                                              context,
                                            );
                                          } else {
                                            OrdersCubit.get(context).editOrder(
                                              widget.existingOrder!.id,
                                              orderType,
                                              deliveryType,
                                              priceController.text,
                                              cubit.priceController.text,
                                              pickupCityController.text,
                                              pickupAreaController.text,
                                              (code.text.isEmpty
                                                      ? "+962"
                                                      : code.text) +
                                                  (pickupPhoneController.text),
                                              deliveryCityController.text,
                                              deliveryAreaController.text,
                                              (code2.text.isEmpty
                                                      ? "+962"
                                                      : code2.text) +
                                                  deliveryPhoneController.text,
                                              vehicleType,
                                              (AppCubit.get(context)
                                                              .accountType ==
                                                          3 &&
                                                      AppCubit.get(context)
                                                              .accountType ==
                                                          2)
                                                  ? null
                                                  : pickupLatitude,
                                              (AppCubit.get(context)
                                                              .accountType ==
                                                          3 &&
                                                      AppCubit.get(context)
                                                              .accountType ==
                                                          2)
                                                  ? null
                                                  : pickupLongitude,
                                              (AppCubit.get(context)
                                                              .accountType ==
                                                          3 &&
                                                      AppCubit.get(context)
                                                              .accountType ==
                                                          2)
                                                  ? null
                                                  : deliveryLatitude,
                                              (AppCubit.get(context)
                                                              .accountType ==
                                                          3 &&
                                                      AppCubit.get(context)
                                                              .accountType ==
                                                          2)
                                                  ? null
                                                  : deliveryLongitude,
                                              notesController.text,
                                              image,
                                              context,
                                            );
                                          }
                                        }
                                      },
                                    ),
                                  );
                          },
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
