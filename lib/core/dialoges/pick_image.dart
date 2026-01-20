import 'package:click_express/widgets/custom_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../features/auth/cubit/auth_cubit.dart';
import '../../features/layout/cubit/app_cubit.dart';
import '../color_manager/color_manager.dart';

// ignore: must_be_immutable
class PickImageDialog extends StatefulWidget {
  const PickImageDialog({super.key, this.idImage});
  final idImage;

  @override
  State<PickImageDialog> createState() => _PickImageDialogState();
}

class _PickImageDialogState extends State<PickImageDialog> {
  var imageFile;

  @override
  void initState() {
    AppCubit.get(context).image = null;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) async {
        if (state is ImageCamera || state is ImageGallery) {
          final appCubit = AppCubit.get(context);
          final image = appCubit.image;
          if (image != null && widget.idImage != null) {
            // print("✅ تم التقاط الصورة: $image");
            await AuthCubit.get(context).updateProfile(id_image: image);
          }
        }
      },
      builder: (context, state) {
        return SimpleDialog(
          backgroundColor: Colors.white,
          title: CustomText(
            text: ('Select...').tr(),
            fontSize: 20.sp,
            fontWeight: FontWeight.w900,
            color: Colors.black,
          ),
          children: [
            SimpleDialogOption(
              child: Row(
                children: [
                  Icon(Icons.camera_alt_outlined,
                      size: 30.sp, color: Colors.black),
                  SizedBox(width: 30.w),
                  CustomText(
                    text: ('Pick From Camera'.tr()),
                    fontSize: 17.sp,
                    color: ColorManager.blueColor,
                    fontWeight: FontWeight.w700,
                  ),
                ],
              ),
              onPressed: () async {
                await AppCubit.get(context).pickFromCamera(context);
              },
            ),
            SimpleDialogOption(
              child: Row(
                children: [
                  Icon(Icons.image_outlined, size: 30.sp, color: Colors.black),
                  SizedBox(width: 30.w),
                  CustomText(
                    text: ('Pick From Gallery'.tr()),
                    fontSize: 17.sp,
                    color: ColorManager.blueColor,
                    fontWeight: FontWeight.w700
                  ),
                ],
              ),
              onPressed: () async {
                await AppCubit.get(context).pickFromGallery(context);
              },
            ),
          ],
        );
      },
    );
  }
}
