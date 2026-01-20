part of '../view.dart';

class Body extends StatelessWidget {
  Body({super.key});
  final sources = [
    {
      "title": "الكل",
      "icon": "assets/images/all.png",
      "count": "يوجد 19 طلب",
      "counter": "19"
    },
    {
      "title": "متجر",
      "icon": "assets/images/store.png",
      "count": "يوجد 4 طلبات",
      "counter": "4"
    },
    {
      "title": "مستخدم",
      "icon": "assets/images/user.png",
      "count": "يوجد 8 طلبات",
      "counter": "8"
    },
    {
      "title": "منتجي إدارة",
      "icon": "assets/images/magegement.png",
      "count": "يوجد 5 طلبات",
      "counter": "5"
    },
    {
      "title": "كابتن",
      "icon": "assets/images/captain.png",
      "count": "يوجد 2 طلب",
      "counter": "2"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeliveryRequestsCubit, DeliveryRequestsState>(
      listener: (context, state) {},
      builder: (context, state) {
        var requests =
            context.watch<DeliveryRequestsCubit>().getDeliveryRequestsModel ??
                DeliveryRequestsModel();
        return state is GetDeliveryRequestsSuccess
            ? Stack(
                alignment: AlignmentDirectional.centerEnd,
                children: [
                  Stack(
                    alignment: AlignmentDirectional.topEnd,
                    children: [
                      Container(
                        height: 1.sh,
                        width: 120.w,
                        decoration: BoxDecoration(
                            color: ColorManager.blueColor,
                            borderRadius: BorderRadiusDirectional.only(
                                topStart: Radius.circular(38.r))),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10.h),
                            CustomText(
                                text: "مصدر الطلب",
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600),
                            SizedBox(height: 10.h),
                            ListView.separated(
                              padding: EdgeInsets.symmetric(vertical: 15.h),
                              itemCount: sources.length,
                              shrinkWrap: true,
                              separatorBuilder: (_, __) =>
                                  SizedBox(height: 15.h),
                              itemBuilder: (context, index) {
                                final item = sources[index];
                                return Stack(
                                  alignment: AlignmentDirectional.centerEnd,
                                  children: [
                                    Card(
                                      color: Colors.white,
                                      margin:
                                          EdgeInsetsDirectional.only(end: 20.w),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusDirectional.only(
                                                topEnd: Radius.circular(30.r),
                                                bottomStart:
                                                    Radius.circular(30.r),
                                                topStart: Radius.circular(10.r),
                                                bottomEnd:
                                                    Radius.circular(10.r)),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 10.h),
                                        child: ListTile(
                                          leading: Image.asset(
                                              item["icon"].toString(),
                                              height: 70.h,
                                              width: 70.w),
                                          title: CustomText(
                                              text: item["title"].toString(),
                                              googlefont: "inter",
                                              fontSize: 22.sp,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xFF4A4B4D)),
                                          subtitle: CustomText(
                                              text:
                                                  "${index != 0 ? "يوجد" : ""} ${requests.data != null ? (index == 0 ? requests.data!.stats!.all ?? "0" : index == 1 ? requests.data!.stats!.vendorOrders ?? "0" : index == 2 ? requests.data!.stats!.customerOrders ?? "0" : index == 3 ? requests.data!.stats!.managementOrders ?? "0" : requests.data!.stats!.driverOrders ?? "0") : "0"} طلبات",
                                              googlefont: "inter",
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              color: const Color(0xFFB6B7B7)),
                                          onTap: () {
                                            if (requests.data!.orders != null) {
                                              MagicRouter.navigateTo(
                                                  context,
                                                  RequestsDetails(
                                                      index == 0
                                                          ? requests.data!
                                                              .orders!.list
                                                          : index == 1
                                                              ? requests.data!
                                                                  .orders!.list!
                                                                  .where((element) =>
                                                                      element
                                                                          .userType ==
                                                                      "vendor")
                                                                  .toList()
                                                              : index == 2
                                                                  ? requests
                                                                      .data!
                                                                      .orders!
                                                                      .list!
                                                                      .where((element) =>
                                                                          element.userType ==
                                                                          "customer")
                                                                      .toList()
                                                                  : index == 3
                                                                      ? requests
                                                                          .data!
                                                                          .orders!
                                                                          .list!
                                                                          .where((element) =>
                                                                              element.userType ==
                                                                              "management_producers")
                                                                          .toList()
                                                                      : requests
                                                                          .data!
                                                                          .orders!
                                                                          .list!
                                                                          .where((element) =>
                                                                              element.userType ==
                                                                              "driver")
                                                                          .toList(),
                                                      item["title"]));
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                    Container(
                                      height: 45.h,
                                      width: 45.w,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: ColorManager.redColor,
                                          border: Border.all(
                                              color: Colors.white, width: 4.w)),
                                      child: Center(
                                        child: CustomText(
                                            text:
                                                "${requests.data != null ? (index == 0 ? requests.data!.stats!.all ?? "0" : index == 1 ? requests.data!.stats!.vendorOrders ?? "0" : index == 2 ? requests.data!.stats!.customerOrders ?? "0" : index == 3 ? requests.data!.stats!.managementOrders ?? "0" : requests.data!.stats!.driverOrders ?? "0") : "0"}",
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white),
                                      ),
                                    )
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              )
            : state is GetDeliveryRequestsLoading
                ? Center(
                    child: CircularProgressIndicator(
                        color: ColorManager.blueColor))
                : state is GetDeliveryRequestsFailed
                    ? Center(
                        child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            child: CustomText(
                                text: state.error,
                                color: ColorManager.blueColor,
                                align: TextAlign.center,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600)))
                    : SizedBox();
      },
    );
  }
}
