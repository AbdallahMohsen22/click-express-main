part of '../view.dart';

class PricingTable extends StatefulWidget {
  const PricingTable({super.key});

  @override
  State<PricingTable> createState() => _PricingTableState();
}

class _PricingTableState extends State<PricingTable> {
  @override
  void initState() {

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrdersCubit, OrdersState>(
      listener: (context, state) {},
      builder: (context, state) {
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
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const CustomAppBar(),
                  SizedBox(height: 20.h),
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                        start: 20.w, end: 5.w, bottom: 20.h),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              height: 25.h,
                              width: 25.w,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  border: Border.all(
                                      color: Colors.grey[400]!, width: 2.w)),
                              child: Center(
                                  child: Icon(Icons.done_outlined,
                                      size: 15.sp,
                                      color: const Color(0xFFFF0000))),
                            ),
                            CustomText(
                                text: " جدول تسعيره التوصيل",
                                color: ColorManager.brawnColor,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w700)
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Text.rich(
                          maxLines: 20,
                          TextSpan(
                            text: 'يتيح لك',
                            style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400),
                            children: [
                              TextSpan(
                                  text: ' CLICK EXPRESS ',
                                  style: GoogleFonts.poppins(
                                      color: const Color(0xFFFF0000),
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400)),
                              TextSpan(
                                  text:
                                      'میزه تحديد أجور توصيل طلبك بنفسك ، ولكن يجب أن تكون أجور التوصيل دائما مجزيه للسائق ومتوافقه مع معطيات ومسافه الطلب ، اذا كان اختيارك لاجور لا تتناسب مع معطيات ومسافه التوصيله قد يتاخر حجزه بسبب عدم تناسب اجور التوصيل مع السائقين . ويمكنك ايضا ',
                                  style: GoogleFonts.poppins(
                                      color: Colors.black,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400)),
                              TextSpan(
                                  text:
                                      'رفع اجور التوصيل بعد انشاء الطلب اذا لاحظت تاخر في حجز طلبك من قبل السائقين .',
                                  style: GoogleFonts.poppins(
                                      color: Colors.black,
                                      fontSize: 16.sp,
                                      decorationColor: const Color(0xFFFF0000),
                                      fontWeight: FontWeight.w400,
                                      decoration: TextDecoration.underline))
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  state is GetDeliveryPricingSuccess
                      ? ListPricing(state.data!.data!)
                      : OrdersCubit.get(context).deliveryPricingData != null
                          ? ListPricing(OrdersCubit.get(context).deliveryPricingData!.data!)
                          : Skeletonizer(enabled: true, child: ListPricing(null))
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
