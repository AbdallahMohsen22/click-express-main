part of '../view.dart';

// ignore: must_be_immutable
class PhotoView extends StatefulWidget {
  const PhotoView({super.key});

  @override
  State<PhotoView> createState() => _PhotoViewState();
}

class _PhotoViewState extends State<PhotoView> {
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final authCubit = context.read<AuthCubit>();
      final appCubit = context.read<AppCubit>();
      authCubit.initLocationStatus(appCubit.accountType, context);
      if (authCubit.isActive) {
        await authCubit.getLocationAndUpdate(appCubit.accountType, context);
        if (!mounted) return;
        authCubit.startAutoUpdate(appCubit.accountType, context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {},
      builder: (context, state) {
        final authCubit = context.watch<AuthCubit>();
        final appCubit = context.watch<AppCubit>();
        final profile = authCubit.getUserDataModel!;
        bool? isActive = authCubit.isActive;
        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                isLoading
                    ? Center(
                        child: SizedBox(
                            height: 25.h,
                            width: 25.w,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: ColorManager.blueColor)))
                    : Directionality(
                        textDirection: TextDirection.ltr,
                        child: Switch(
                            value: isActive,
                            inactiveThumbColor: Colors.black54,
                            inactiveTrackColor:
                                const Color(0xFFD7D7D7).withOpacity(.7),
                            activeTrackColor:
                                const Color(0xFFD7D7D7).withOpacity(.7),
                            trackOutlineColor: const WidgetStatePropertyAll(
                                Colors.transparent),
                            activeColor: const Color(0xFF4FC514),
                            onChanged: (v) async {
                              setState(() => isLoading = true);

                              if (v) {
                                bool ok = await checkPermissionsAndService();

                                if (!ok) {
                                  setState(() => isLoading = false);
                                  int attempts = 0;
                                  Timer.periodic(const Duration(seconds: 1),
                                      (timer) async {
                                    attempts++;
                                    bool serviceEnabled = await Geolocator
                                        .isLocationServiceEnabled();
                                    if (serviceEnabled) {
                                      timer.cancel();
                                      setState(() => isLoading = true);
                                      await authCubit.getLocationAndUpdate(
                                          appCubit.accountType, context);
                                      authCubit.startAutoUpdate(
                                          appCubit.accountType, context);
                                      setState(() => isLoading = false);
                                    } else if (attempts >= 15) {
                                      timer.cancel();
                                    }
                                  });

                                  return;
                                }

                                await authCubit.getLocationAndUpdate(
                                    appCubit.accountType, context);
                                authCubit.startAutoUpdate(
                                    appCubit.accountType, context);
                              } else {
                                authCubit.stopAutoUpdate();
                                authCubit.isActive = false;
                                authCubit.updateLocationUser(0, 0,
                                    city: null, area: null);
                                authCubit.emit(LocationUpdatedState());
                                await Geolocator.openLocationSettings();
                              }

                              setState(() => isLoading = false);
                            }),
                      ),
                Center(
                  child: InkWell(
                    onTap: () {
                      PusherService().disconnect();
                      MagicRouter.navigateAndPopAll(AccountType());
                      AuthCubit.get(context).logout();
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.logout, color: Colors.red, size: 25.w),
                        CustomText(
                            text: "  تسجيل الخروج  ",
                            color: Colors.red,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600)
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: AlignmentDirectional.bottomStart,
                  children: [
                    Padding(
                        padding: EdgeInsetsDirectional.only(start: 10.w),
                        child: Container(
                            width: 100.w,
                            height: 100.h,
                            clipBehavior: Clip.antiAlias,
                            decoration: const BoxDecoration(
                                color: ColorManager.blueColor,
                                shape: BoxShape.circle),
                            child: CachedNetworkImage(
                                imageUrl:
                                    profile.data!.profile!.profileImage ?? "",
                                errorListener: (p0) => Icon(
                                    Icons.person_outline,
                                    color: Colors.white,
                                    size: 40.w),
                                errorWidget: (context, url, error) => Icon(
                                    Icons.person_outline,
                                    color: Colors.white,
                                    size: 40.w),
                                fit: BoxFit.cover,
                                height: 20.h))),
                    PositionedDirectional(
                        bottom: 5.h,
                        start: 3,
                        child: CircleAvatar(
                            radius: 15.r,
                            backgroundColor: ColorManager.primaryColor,
                            child: Icon(Icons.camera_alt_outlined,
                                color: Colors.white, size: 20.w)))
                  ],
                ),
                SizedBox(height: 10.h),
                InkWell(
                  onTap: () {
                    MagicRouter.navigateTo(context, const EditInfo());
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.edit,
                          color: const Color(0xFFB60F1A), size: 20.w),
                      CustomText(
                          text: " تعديل البيانات",
                          color: const Color(0xFFB60F1A),
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600)
                    ],
                  ),
                ),
                SizedBox(height: 10.h),
                CustomText(
                    text: "مرحبا ${profile.data!.profile!.firstName ?? ""}",
                    color: const Color(0xFF4A4B4D),
                    fontSize: 17.sp,
                    fontWeight: FontWeight.bold),
                SizedBox(height: 10.h),
              ],
            )
          ],
        );
      },
    );
  }
}
