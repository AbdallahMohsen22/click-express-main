part of '../view.dart';

class FoodOfferCard extends StatefulWidget {
  const FoodOfferCard({super.key, this.getAdsModel});
  final Ads? getAdsModel;

  @override
  State<FoodOfferCard> createState() => _FoodOfferCardState();
}

class _FoodOfferCardState extends State<FoodOfferCard> {
  late final PageController _pageController;
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);

    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (widget.getAdsModel == null || widget.getAdsModel!.data!.isEmpty)
        return;

      _currentPage++;
      if (_currentPage >= widget.getAdsModel!.data!.length) {
        _currentPage = 0;
      }
      _pageController.animateToPage(_currentPage,
          duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: .2.sh,
      child: PageView.builder(
        controller: _pageController,
        physics: const BouncingScrollPhysics(),
        itemCount:
            widget.getAdsModel != null ? widget.getAdsModel!.data!.length : 1,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              if (widget.getAdsModel != null) {
                if (widget.getAdsModel!.data![index].link != null) {
                  launchUrlCustom(widget.getAdsModel!.data![index].link ?? " ");
                }
              }
            },
            child: Container(
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 4)),
                ],
              ),
              child: Stack(
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                  colors: [Colors.black87, Colors.black54],
                               ),
                            ),
                            child: widget.getAdsModel != null
                                ? CachedNetworkImage(
                                    imageUrl:
                                        widget.getAdsModel!.data![index].imageUrl!,
                                    width: 1.sw,
                                    height: 150.h,
                                    errorWidget: (context, url, error) =>
                                        Icon(Icons.error, color: Colors.white),
                                    fit: BoxFit.fill)
                                : Image.network(
                                    "https://cdn-icons-png.flaticon.com/512/3075/3075977.png",
                                width: 1.sw,
                                    height: 150.h,
                                    fit: BoxFit.fill)),
                      ),
                      // PositionedDirectional(
                      //   end: 2,
                      //   top: 5,
                      //   child: Container(
                      //       padding: EdgeInsets.symmetric(
                      //           horizontal: 10.w, vertical: 8.h),
                      //       decoration: const BoxDecoration(
                      //           color: Color(0xFF4A43EC),
                      //           shape: BoxShape.circle),
                      //       child: CustomText(
                      //           text: widget.getAdsModel != null
                      //               ? " ${widget.getAdsModel!.data![index].discount_percentage!.split(".")[0]}%\nOFF "
                      //               : "10%\nOFF",
                      //           align: TextAlign.center,
                      //           color: Colors.white,
                      //           fontSize: 12,
                      //           fontWeight: FontWeight.bold)),
                      // )
                    ],
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                        top: 12.h, bottom: 12.h, end: 12.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Stack(
                        //   alignment: AlignmentDirectional.topEnd,
                        //   children: [
                        //     // Padding(
                        //     //   padding: EdgeInsetsDirectional.only(end: 20.w),
                        //     //   child: ClipRRect(
                        //     //       borderRadius: BorderRadius.circular(12),
                        //     //       child: widget.getAdsModel != null
                        //     //           ? CachedNetworkImage(
                        //     //               imageUrl: widget.getAdsModel!
                        //     //                   .data![index].imageUrl!,
                        //     //               width: 100.w,
                        //     //               height: 100.h,
                        //     //               errorWidget: (context, url, error) =>
                        //     //                   Icon(Icons.error,
                        //     //                       color: Colors.white),
                        //     //               fit: BoxFit.cover)
                        //     //           : Image.network(
                        //     //               "https://cdn-icons-png.flaticon.com/512/3075/3075977.png",
                        //     //               width: 100.w,
                        //     //               height: 100.h,
                        //     //               fit: BoxFit.cover)),
                        //     // ),
                        //
                        //   ],
                        // ),
                        Expanded(
                          child: Padding(
                            padding:   EdgeInsetsDirectional.only(start: 5.w,end: 2.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                    text: widget.getAdsModel != null
                                        ? widget.getAdsModel!.data![index]
                                                .title ??
                                            " "
                                        : "BURGER",
                                    color: Colors.yellow,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20.sp),
                                SizedBox(height: 4.h),
                                CustomText(
                                    text: widget.getAdsModel != null
                                        ? widget.getAdsModel!.data![index]
                                                .description ??
                                            " "
                                        : "Today's Hot offer",
                                    color: Colors.white70,
                                    maxLines: 3,
                                    fontSize: 14.sp)
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
