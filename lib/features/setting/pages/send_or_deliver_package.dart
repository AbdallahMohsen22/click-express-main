part of '../view.dart';

class SendOrDeliverPackage extends StatefulWidget {
  const SendOrDeliverPackage({super.key, this.isSend = true});
  final bool? isSend;

  @override
  State<SendOrDeliverPackage> createState() => SendOrDeliverPackageState();
}

class SendOrDeliverPackageState extends State<SendOrDeliverPackage> {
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
  String orderType = "package";
  String deliveryType = "instant";
  String vehicleType = "car";
  final TextEditingController code = TextEditingController();
  final TextEditingController code2 = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  var image;
  @override
  Widget build(BuildContext context) {
    var cubit = context.watch<AppCubit>();

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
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
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomAppBar(text: widget.isSend! ? "ارسال طرد" : "جلب طرد"),
                SizedBox(height: 20.h),
                CustomText(
                    text: "   موقع ${widget.isSend! ? "الاستلام" : "التوصيل"}",
                    color: ColorManager.brawnColor,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold),
                CustomReceipt(
                    widget.isSend!
                        ? "استخدام بيانات المرسل المسجلة"
                        : "استخدام بيانات المستلم المسجلة",
                    FontWeight.w600,
                    0,
                    code: widget.isSend! ? code : code2,
                    onProfileUsed: () => setState(() {}),
                    phoneController: widget.isSend!
                        ? pickupPhoneController
                        : deliveryPhoneController,
                    cityController: widget.isSend!
                        ? pickupCityController
                        : deliveryCityController,
                    city2Controller: widget.isSend!
                        ? deliveryCityController
                        : pickupCityController,
                    areaController: widget.isSend!
                        ? pickupAreaController
                        : deliveryAreaController,
                    onLocationPicked: widget.isSend!
                        ? (lat, lng) {
                            pickupLatitude = lat;
                            pickupLongitude = lng;
                          }
                        : (lat, lng) {
                            deliveryLatitude = lat;
                            deliveryLongitude = lng;
                          }),
                Divider(height: 10.h, color: Colors.black.withOpacity(.15)),
                CustomReceipt(widget.isSend! ? "موقع التوصيل" : "موقع الاستلام",
                    FontWeight.bold, 1,
                    fontSize: 20.sp,
                    code: !widget.isSend! ? code : code2,
                    onProfileUsed: () => setState(() {}),
                    phoneController: !widget.isSend!
                        ? pickupPhoneController
                        : deliveryPhoneController,
                    cityController: !widget.isSend!
                        ? pickupCityController
                        : deliveryCityController,
                    city2Controller: !widget.isSend!
                        ? pickupCityController
                        : deliveryCityController,
                    areaController: !widget.isSend!
                        ? pickupAreaController
                        : deliveryAreaController,
                    onLocationPicked: !widget.isSend!
                        ? (lat, lng) {
                            pickupLatitude = lat;
                            pickupLongitude = lng;
                          }
                        : (lat, lng) {
                            deliveryLatitude = lat;
                            deliveryLongitude = lng;
                          }),
                Transportation(
                    vehicleType: vehicleType,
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
                SizedBox(height: 40.h),
                Center(
                  child: BlocConsumer<OrdersCubit, OrdersState>(
                    listener: (context, state) {},
                    builder: (context, state) {
                      return state is AddOrderLoading
                          ? CircularProgressIndicator(
                              color: ColorManager.blueColor)
                          : CustomButton(
                              vertical: 18.h,
                              text: "انشاء الطلب",
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  if (AppCubit.get(context).accountType != 3 &&
                                      AppCubit.get(context).accountType != 2) {
                                    if (pickupLatitude == null ||
                                        pickupLongitude == null) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                "الرجاء تحديد موقع المرسل على الخريطة")),
                                      );
                                      return;
                                    }
                                    if (deliveryLatitude == null ||
                                        deliveryLongitude == null) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                "الرجاء تحديد موقع المستلم على الخريطة")),
                                      );
                                      return;
                                    }
                                  }
                                  OrdersCubit.get(context).addOrder(
                                    orderType,
                                    deliveryType,
                                    priceController.text,
                                    cubit.priceController.text,
                                    pickupCityController.text,
                                    pickupAreaController.text,
                                    (code.text.isEmpty ? "+962" : code.text) +
                                        ((AppCubit.get(context).accountType ==
                                                    3 &&
                                                AppCubit.get(context)
                                                        .accountType ==
                                                    2)
                                            ? deliveryPhoneController.text
                                            : pickupPhoneController.text),
                                    deliveryCityController.text,
                                    deliveryAreaController.text,
                                    (code2.text.isEmpty ? "+962" : code2.text) +
                                        ((AppCubit.get(context).accountType ==
                                                    3 &&
                                                AppCubit.get(context)
                                                        .accountType ==
                                                    2)
                                            ? deliveryPhoneController.text
                                            : deliveryPhoneController.text),
                                    vehicleType,
                                    (AppCubit.get(context).accountType == 3 &&
                                            AppCubit.get(context).accountType ==
                                                2)
                                        ? null
                                        : pickupLatitude,
                                    (AppCubit.get(context).accountType == 3 &&
                                            AppCubit.get(context).accountType ==
                                                2)
                                        ? null
                                        : pickupLongitude,
                                    (AppCubit.get(context).accountType == 3 &&
                                            AppCubit.get(context).accountType ==
                                                2)
                                        ? null
                                        : deliveryLatitude,
                                    (AppCubit.get(context).accountType == 3 &&
                                            AppCubit.get(context).accountType ==
                                                2)
                                        ? null
                                        : deliveryLongitude,
                                    notesController.text,
                                    image,
                                    context,
                                  );
                                }
                              },
                              margin: EdgeInsets.only(
                                  right: 20.w, bottom: 20.h, left: 20.w),
                            );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
