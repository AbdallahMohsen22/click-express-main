import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/color_manager/color_manager.dart';

// ignore: must_be_immutable
class CustomCachedNetworkImage extends StatelessWidget {
  CustomCachedNetworkImage(this.image, this.height, this.width,
      {super.key, this.image2, this.radius, this.fit});
  String? image;
  var image2;
  int height = 90;
  var width;
  var radius;
  BoxFit? fit;
  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
        imageUrl: image!,
        fit: fit ?? BoxFit.contain,
        imageBuilder: (context, imageProvider) => Container(
              height: height.h,
              width: width,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(radius ?? 5.r),
                  image: DecorationImage(
                      image: imageProvider, fit: fit ?? BoxFit.contain)),
            ),
        placeholder: (context, url) => SizedBox(height: height.h, width: width),
        errorWidget: (context, url, error) => Container(
            decoration: BoxDecoration(
                color:
                    image2 == null ? ColorManager.primaryColor : Colors.white,
                borderRadius: BorderRadius.circular(radius ?? 5.r)),
            height: height.h,
            width: width,
            child: Center(
                child: Icon(image2 ?? Icons.person,
                    color: image2 == null ? Colors.white : Colors.black,
                    size: width < 50.w ? 30.w : 50.w))));
  }
}
