part of '../view.dart';

class ConfirmOrderDialog extends StatelessWidget {
  const ConfirmOrderDialog({super.key, this.orderId});
  final orderId;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        MagicRouter.navigateAndPopAll(AppLayout());
        return false;
      },
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.r)),
        child: Container(
          height: 200.h,
          margin: EdgeInsets.symmetric(vertical: 25.h, horizontal: 20.w),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(18.r)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                  text: "تم إنشاء الطلب بنجاح",
                  fontSize: 20.sp,
                  align: TextAlign.start,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.brawnColor),
              SizedBox(height: 35.h),
              CustomButton(
                  vertical: 18.h,
                  text: "التالي",
                  width: .4.sw,
                  onTap: () {
                    MagicRouter.navigateTo(
                        context, OrderDetail(orderId: orderId));
                  })
            ],
          ),
        ),
      ),
    );
  }
}

class IncreaseFeeDialog extends StatefulWidget {
  IncreaseFeeDialog(
      {super.key, this.orderId, this.orderTpye, this.priceController});
  final orderId;
  final orderTpye;
  TextEditingController? priceController = TextEditingController();
  @override
  State<IncreaseFeeDialog> createState() => _IncreaseFeeDialogState();
}

class _IncreaseFeeDialogState extends State<IncreaseFeeDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 25.h, horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                  text: widget.orderTpye != null
                      ? "اعتراض الكابتن"
                      : "زيادة الأجور",
                  fontSize: 20.sp,
                  align: TextAlign.start,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.brawnColor),
              SizedBox(height: 20.h),
              CustomTextFormField(
                  controller: widget.priceController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'أدخل السعر';
                    }
                    return null;
                  },
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))
                  ],
                  fillColor: ColorManager.white,
                  borderColor: ColorManager.greyColor),
              SizedBox(height: 20.h),
              CustomButton(
                  vertical: 18.h,
                  text: "تأكيد",
                  width: .4.sw,
                  onTap: () async {
                    if (widget.priceController!.text.isNotEmpty) {
                      widget.orderTpye != null
                          ? await OrdersCubit.get(context)
                              .complainOrderDelivered(widget.orderId,
                                  widget.priceController!.text, context)
                          : await OrdersCubit.get(context).increaseFee(
                              widget.orderId,
                              widget.priceController!.text,
                              context);
                    }
                  })
            ],
          ),
        ),
      ),
    );
  }
}
