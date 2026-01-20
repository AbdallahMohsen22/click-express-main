part of '../auth.dart';

// ignore: must_be_immutable
class CheckAccount extends StatefulWidget {
  CheckAccount(
      {super.key,
      required this.phone,
      this.isSend = false,
      this.isForget = false,
      this.isSignUp = false});

  String? phone;
  bool? isSend;
  bool? isForget;
  bool? isSignUp;
  @override
  State<CheckAccount> createState() => _CheckAccountState();
}

class _CheckAccountState extends State<CheckAccount> {
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  String code = '';

  void _updateCode() {
    setState(() {
      code = _controllers.map((c) => c.text).join();
    });
  }

  int _secondsRemaining = 0;
  Timer? _timer;

  void _startResendTimer() {
    setState(() {
      _secondsRemaining = 120;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        timer.cancel();
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var f in _focusNodes) {
      f.dispose();
    }
    for (var c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appCubit = context.watch<AppCubit>();
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.white,
              statusBarIconBrightness: Brightness.dark),
          leading: const SizedBox(),
          toolbarHeight: 0),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {},
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                    padding: EdgeInsets.only(bottom: 50.h, top: 100.h),
                    child: Image.asset(AppImages.otp, height: 235.h)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomText(
                          text: "التحقق من OTP",
                          color: Colors.black,
                          fontSize: 24.sp,
                          align: TextAlign.start,
                          fontWeight: FontWeight.w700),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(
                                    text: "أدخل رمز OTP المرسل إلى ",
                                    color: const Color(0xFF3A3A3A),
                                    fontSize: 16.sp,
                                    maxLines: 1,
                                    align: TextAlign.center,
                                    fontWeight: FontWeight.w500),
                                CustomText(
                                    text: widget.phone,
                                    color: const Color(0xFF3A3A3A),
                                    maxLines: 1,
                                    fontSize: 15.sp,
                                    align: TextAlign.center,
                                    fontWeight: FontWeight.w700),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Column(
                        children: [
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 20.h),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: List.generate(4, (index) {
                                  return Container(
                                    width: 60.w,
                                    height: 70.h,
                                    decoration: UnderlineTabIndicator(
                                      borderSide: BorderSide(
                                          color: const Color(0xFF2743FD),
                                          width: 1.w),
                                    ),
                                    child: Center(
                                      child: TextField(
                                        controller: _controllers[index],
                                        focusNode: _focusNodes[index],
                                        keyboardType: TextInputType.number,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly
                                        ],
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.montserrat(
                                            fontSize: 24.sp,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500),
                                        maxLength: 1,
                                        decoration: InputDecoration(
                                            counterText: "",
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                    vertical: 10.h),
                                            enabledBorder: OutlineInputBorder(
                                                borderSide: const BorderSide(
                                                    color: Colors.transparent),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        12.r)),
                                            focusedBorder: OutlineInputBorder(
                                                borderSide: const BorderSide(
                                                    color: Colors.transparent),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        12.r))),
                                        onChanged: (value) {
                                          if (value.isNotEmpty) {
                                            if (index < 3) {
                                              FocusScope.of(context)
                                                  .requestFocus(
                                                      _focusNodes[index + 1]);
                                            } else {
                                              _focusNodes[index].unfocus();
                                            }
                                          } else {
                                            if (index > 0) {
                                              FocusScope.of(context)
                                                  .requestFocus(
                                                      _focusNodes[index - 1]);
                                            }
                                          }
                                          _updateCode();
                                        },
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                          CustomText(
                              text: "ألم تستلم رمز التحقق لمرة واحدة؟",
                              color: const Color(0xFFB9B9B9),
                              fontSize: 14.sp,
                              align: TextAlign.center,
                              fontWeight: FontWeight.w500),
                          SizedBox(height: 10.h),
                          _secondsRemaining > 0
                              ? CustomText(
                                  text:
                                      "إعادة الإرسال بعد $_secondsRemaining ثانية",
                                  color: Colors.grey,
                                  fontSize: 16.sp,
                                  align: TextAlign.center,
                                  fontWeight: FontWeight.w400)
                              : InkWell(
                                  onTap: () {
                                    AuthCubit.get(context)
                                        .sendCode(widget.phone, context);
                                    _startResendTimer();
                                  },
                                  child: CustomText(
                                      text: "إعادة إرسال OTP",
                                      color: const Color(0xFF3223BA),
                                      fontSize: 16.sp,
                                      align: TextAlign.center,
                                      fontWeight: FontWeight.w400)),
                        ],
                      ),
                      SizedBox(height: 50.h),
                      state is VerifyCodeLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                  color: ColorManager.blueColor))
                          : CustomButton(
                              text: "تاكيد",
                              color: code.length == 4
                                  ? ColorManager.blueColor
                                  : Colors.grey[300],
                              onTap: code.length == 4
                                  ? () {
                                      AuthCubit.get(context).verifyCode(
                                          appCubit.accountType,
                                          widget.phone,
                                          code,
                                          widget.isForget,
                                          context);
                                    }
                                  : () {}),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
