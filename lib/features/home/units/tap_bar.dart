part of '../view.dart';

Future<bool> checkPermissionsAndService() async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    await Geolocator.openLocationSettings();
    return false;
  }

  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied ||
      permission == LocationPermission.deniedForever) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return false;
    }
  }

  return true;
}

class TapBar extends StatefulWidget {
  const TapBar({super.key, this.arrow, this.widgetCenter, this.onTap});

  final void Function()? onTap;
  final Widget? widgetCenter;
  final Widget? arrow;

  @override
  State<TapBar> createState() => _TapBarState();
}

class _TapBarState extends State<TapBar> {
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
    final authCubit = context.watch<AuthCubit>();
    final appCubit = context.watch<AppCubit>();
    final city = authCubit.city;
    bool isActive = authCubit.isActive;
    final area = authCubit.area;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        decoration: BoxDecoration(
            color: const Color(0xFF4B90BC),
            borderRadius:
                BorderRadiusDirectional.only(bottomEnd: Radius.circular(30.r))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: widget.onTap ?? () {},
              child: widget.arrow ??
                  Container(
                      width: 60.w,
                      height: 60.h,
                      clipBehavior: Clip.antiAlias,
                      decoration: const BoxDecoration(
                          color: ColorManager.blueColor,
                          shape: BoxShape.circle),
                      child: CachedNetworkImage(
                          imageUrl: authCubit.getUserDataModel == null
                              ? ""
                              : (authCubit.getUserDataModel!.data!.profile!
                                      .profileImage ??
                                  ""),
                          errorListener: (p0) => Icon(Icons.person_outline,
                              color: Colors.white, size: 40.w),
                          errorWidget: (context, url, error) => Icon(
                              Icons.person_outline,
                              color: Colors.white,
                              size: 40.w),
                          fit: BoxFit.cover,
                          height: 20.h)),
            ),
            SizedBox(
                width: .55.sw,
                child: widget.widgetCenter ??
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.r),
                              border:
                                  Border.all(color: Colors.white, width: 2.w)),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: CustomText(
                                text: authCubit.getUserDataModel == null
                                    ? ""
                                    : ("${authCubit.getUserDataModel!.data!.profile!.firstName ?? ""} ${authCubit.getUserDataModel!.data!.profile!.lastName ?? ""}"),
                                color: ColorManager.black2Color,
                                align: TextAlign.center,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                        SizedBox(height: 5.h),
                        CustomText(
                            text: "Your Location",
                            color: const Color(0xFFC6C6C6),
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500),
                        InkWell(
                          onTap: () {
                            AppCubit.get(context).currentIndex = 2;
                            MagicRouter.navigateAndPopAll(AppLayout());
                          },
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset("assets/images/location_home.png",
                                  height: 50.h, width: 50.w),
                              CustomText(
                                  text: city != null && area != null
                                      ? "$city ,\n$area"
                                      : "----- , -----",
                                  color: Colors.white,
                                  maxLines: 2,
                                  align: TextAlign.center,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w500),
                            ],
                          ),
                        ),
                      ],
                    )),
            Row(
              children: [
                isLoading
                    ? Center(
                        child: SizedBox(
                            height: 25.h,
                            width: 25.w,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: ColorManager.blueColor)))
                    : Switch(
                        value: isActive,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor:
                            const Color(0xFFF6F6F6).withOpacity(.36),
                        activeTrackColor:
                            const Color(0xFFF6F6F6).withOpacity(.36),
                        trackOutlineColor:
                            const WidgetStatePropertyAll(Colors.transparent),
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
                                bool serviceEnabled =
                                    await Geolocator.isLocationServiceEnabled();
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}
