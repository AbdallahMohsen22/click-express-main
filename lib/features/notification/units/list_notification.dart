part of '../view.dart';

String formatSmartDate(BuildContext context, String dateString) {
  try {
    final date = DateTime.parse(dateString);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetDay = DateTime(date.year, date.month, date.day);
    final diff = today.difference(targetDay).inDays;

    final isArabic = context.locale.languageCode == 'ar';

    if (diff == 0) return isArabic ? "اليوم" : "Today";
    if (diff == 1) return isArabic ? "أمس" : "Yesterday";
    if (diff < 7) return isArabic ? "منذ $diff أيام" : "$diff days ago";
    if (diff < 30) {
      int weeks = (diff / 7).floor();
      return isArabic
          ? "منذ ${weeks == 1 ? 'أسبوع' : '$weeks أسابيع'}"
          : "$weeks week${weeks > 1 ? 's' : ''} ago";
    }
    if (diff < 365) {
      int months = (diff / 30).floor();
      return isArabic
          ? "منذ ${months == 1 ? 'شهر' : '$months أشهر'}"
          : "$months month${months > 1 ? 's' : ''} ago";
    }
    int years = (diff / 365).floor();
    return isArabic
        ? "منذ ${years == 1 ? 'سنة' : '$years سنوات'}"
        : "$years year${years > 1 ? 's' : ''} ago";
  } catch (e) {
    return dateString;
  }
}

class ListNotification extends StatelessWidget {
  const ListNotification({super.key, this.notifications, this.isLoading});
  final isLoading;
  final Map<String, List<NotificationItem>>? notifications;

  @override
  Widget build(BuildContext context) {
    if (notifications.toString() == "{}" && isLoading == null) {
      return Center(
          child: CustomText(
              text: "لا يوجد إشعارات حتى الآن",
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: ColorManager.blueColor));
    } else {
      return RefreshIndicator(
        onRefresh: () async {
          NotificationCubit.get(context).getNotification();
        },
        color: ColorManager.blueColor,
        child: ListView(
          shrinkWrap: true,
          padding: EdgeInsets.all(10.w),
          children: notifications!.entries.map((entry) {
            final date = entry.key;
            final notis = entry.value;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                        text: formatSmartDate(context, date),
                        fontSize: 16.sp,
                        color: Colors.black.withOpacity(.64),
                        fontWeight: FontWeight.w600),
                    InkWell(
                        onTap: () {
                          showDialog(
                              context: context,
                              builder: (context) => ChangeDialog(
                                    text: "هل ترغب فى حذف إشعارات هذا اليوم؟",
                                    onTap: () {
                                      NotificationCubit.get(context)
                                          .deleteNotification(context,
                                              date: date);
                                    },
                                  ));
                        },
                        child: CustomText(
                            text: "حذف إشعارات اليوم",
                            fontSize: 14.sp,
                            color: Colors.black.withOpacity(.64),
                            fontWeight: FontWeight.w600)),
                  ],
                ),
                SizedBox(height: 10.h),
                ...notis.map((n) => Container(
                      margin: EdgeInsets.only(bottom: 10.h),
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18.r),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(.08),
                              blurRadius: 26,
                              offset: const Offset(0, 12))
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                              "assets/images/${n.isAdmin == true ? "noti_icon2" : "noti_icon"}.png",
                              width: 30.w,
                              height: 30.h),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                    text: n.title ?? "بدون عنوان",
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold),
                                CustomText(
                                    text: n.body ?? "",
                                    fontSize: 14.sp,
                                    maxLines: 4),
                                SizedBox(height: 4.h),
                                CustomText(
                                    text: formatOrderDate(n.createdAt ?? "",
                                        order: "notification"),
                                    fontSize: 12.sp,
                                    color: Colors.grey)
                              ],
                            ),
                          ),
                          if (n.data?.orderId != null)
                            InkWell(
                              onTap: () {
                                OrdersCubit.get(context).getOrdersDetails(
                                    n.data!.orderId, context, false);
                              },
                              child: Container(
                                  decoration: BoxDecoration(
                                      color: ColorManager.blueColor,
                                      borderRadius: BorderRadius.circular(8.r)),
                                  padding: const EdgeInsets.all(4),
                                  child: const Icon(Icons.arrow_forward_ios,
                                      color: Colors.white, size: 14)),
                            ),
                        ],
                      ),
                    )),
                SizedBox(height: 20.h)
              ],
            );
          }).toList(),
        ),
      );
    }
  }
}
