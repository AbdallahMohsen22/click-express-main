import 'package:click_express/core/color_manager/color_manager.dart';
import 'package:click_express/features/auth/cubit/auth_cubit.dart';
import 'package:click_express/features/notification/cubit/notification_cubit.dart';
import 'package:click_express/features/orders/cubit/orders_cubit.dart';
import 'package:click_express/features/orders/view.dart';
import 'package:click_express/widgets/custom_app_bar.dart';
import 'package:click_express/widgets/custom_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../core/models/notification_model.dart';
import '../../core/router/router.dart';
import '../layout/cubit/app_cubit.dart';
import '../layout/layout.dart';
import '../track_order/view.dart';

part 'units/list_notification.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  void initState() {
    OrdersCubit.get(context).getOrders();
    NotificationCubit.get(context).getNotification();
    NotificationCubit.get(context).readNotification();
    AuthCubit.get(context).getUserData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final notificationCubit = context.watch<NotificationCubit>();
    final notification = notificationCubit.getNotificationModel;
    return WillPopScope(
      onWillPop: () async {
        AppCubit.get(context).currentIndex = 0;
        MagicRouter.navigateAndPopAll(const AppLayout());
        return true;
      },
      child: Column(
        children: [
          CustomAppBar(
              text: "الاشعارات",
              isIcon: notification != null && notification.data != null
                  ? true
                  : false,
              widget: InkWell(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (context) => ChangeDialog(
                              text: "هل ترغب فى حذف الاشعارات؟",
                              onTap: () {
                                NotificationCubit.get(context)
                                    .deleteNotification(context);
                              },
                            ));
                  },
                  child: Icon(Icons.delete_outline,
                      color: Colors.red, size: 30.w))),
          Expanded(
              child: BlocConsumer<NotificationCubit, NotificationState>(
            listener: (context, state) {},
            builder: (context, state) {
              return state is GetNotificationSuccess
                  ? ListNotification(
                      isLoading: null, notifications: state.data!.data ?? {})
                  : NotificationCubit.get(context).getNotificationModel != null
                      ? ListNotification(
                          isLoading: null,
                          notifications: NotificationCubit.get(context)
                                  .getNotificationModel!
                                  .data ??
                              {})
                      : Skeletonizer(
                          enabled: true,
                          child: ListNotification(notifications: {
                            "2025-11-05": [
                              NotificationItem.fromJson({
                                "id": 145,
                                "receiver_id": 30,
                                "sender_id": 70,
                                "type": "new_order_available",
                                "title": "طلب جديد متاح!",
                                "body":
                                    "تم نشر طلب جديد يناسب نوع مركبتك، يمكنك تصفحه الآن.",
                                "data": {"order_id": 135},
                                "is_read": false,
                                "created_at": "2025-11-05T09:29:40.000000Z",
                                "updated_at": "2025-11-05T09:29:40.000000Z"
                              })
                            ]
                          }, isLoading: "isLoading"));
            },
          )),
        ],
      ),
    );
  }
}
