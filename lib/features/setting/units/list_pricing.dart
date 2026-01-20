part of '../view.dart';

class ListPricing extends StatelessWidget {
  ListPricing(this.dataPricing,{super.key});
  List<DataPricing>? dataPricing = [];
  final List<String>? prices = [
    "1.5 JD",
    "2 JD",
    "2.5 JD",
    "3 JD",
    "4 JD",
    "5 JD",
    "80-8 JD"
  ];
  final List<String>? descriptions = [
    "نفس محيط منطقة المرسل",
    "محيط قريب من منطقة المرسل",
    "منطقة أخرى بالمدينة قريبة بعض الشيء",
    "داخل المدينة(تسعيرة رائجة لأغلب الطلبات )",
    "منطقة داخلية مزدحمة او بعيدة بعض الشيء",
    "محافظات الشمال والوسط والجنوب",
    "لوسائل النقل وحسب الموقع وحجم الحمولة"
  ];
  int? currentIndex = -1;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 50.h,
                  width: .2.sw,
                  decoration: BoxDecoration(
                      color: const Color(0xFF5F5555),
                      borderRadius: BorderRadius.circular(6.r)),
                  child: Center(
                      child: CustomText(
                          text: "التسعيرة",
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold)),
                ),
                SizedBox(width: 5.w),
                Expanded(
                  child: Container(
                    height: 50.h,
                    decoration: BoxDecoration(
                        color: const Color(0xFF5F5555),
                        borderRadius: BorderRadius.circular(6.r)),
                    child: Center(
                        child: CustomText(
                            text: "وصف موقع التسليم",
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15.h),
            StatefulBuilder(
                builder: (context, setState) => SizedBox(
                      height: .39.sh,
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: dataPricing != null
                            ? dataPricing!.length
                            : prices!.length,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 10.h),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  currentIndex = index;
                                  AppCubit.get(context)
                                      .setPrice(dataPricing![index].price!);
                                  // AppCubit.get(context).price = prices![index];
                                });
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    height: 50.h,
                                    width: .2.sw,
                                    decoration: BoxDecoration(
                                        color: (dataPricing != null
                                                ? (AppCubit.get(context)
                                                        .price ==
                                                    dataPricing![index].price)
                                                : (AppCubit.get(context)
                                                        .price ==
                                                    prices![index]))
                                            ? const Color(0xFF0666A3)
                                                .withOpacity(.41)
                                            : Colors.white,
                                        border: Border.all(
                                            color: const Color(0xFF707070),
                                            width: 1.w),
                                        borderRadius:
                                            BorderRadius.circular(6.r)),
                                    child: Center(
                                        child: CustomText(
                                            text: dataPricing != null
                                                ? dataPricing![index].price
                                                : prices![index],
                                            color: const Color(0xFFFF0000),
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.bold)),
                                  ),
                                  SizedBox(width: 5.w),
                                  Expanded(
                                    child: Container(
                                      height: 50.h,
                                      decoration: BoxDecoration(
                                          color: (dataPricing != null
                                                  ? (AppCubit.get(context)
                                                          .price ==
                                                      dataPricing![index].price)
                                                  : (AppCubit.get(context)
                                                          .price ==
                                                      prices![index]))
                                              ? const Color(0xFF0666A3)
                                                  .withOpacity(.41)
                                              : Colors.white,
                                          border: Border.all(
                                              color: const Color(0xFF707070),
                                              width: 1.w),
                                          borderRadius:
                                              BorderRadius.circular(6.r)),
                                      child: Center(
                                          child: CustomText(
                                              text: dataPricing != null
                                                  ? dataPricing![index]
                                                      .description
                                                  : descriptions![index],
                                              color: Colors.black,
                                              fontSize: 13.sp,
                                              fontWeight: FontWeight.w600)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    )),
            CustomButton(
                text: "التالي",
                vertical: 18.h,
                onTap: () {
                  MagicRouter.pop();
                })
          ],
        ),
      ),
    );
  }
}
