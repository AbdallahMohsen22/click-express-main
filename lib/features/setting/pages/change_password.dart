part of '../view.dart';

class ChangePassword extends StatefulWidget {
  ChangePassword({super.key, this.isForget = false, this.reset_token});

  bool? isForget;
  String? reset_token;
  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  var oldPasswordController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFFFAFAFA),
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
          return SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(width: 10.w),
                        InkWell(
                            onTap: () {
                              MagicRouter.pop();
                            },
                            child: Icon(Icons.arrow_back_ios,
                                color: Colors.black, size: 40.w))
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        children: [
                          if (!widget.isForget!)
                            CustomTextFormField(
                                secure: AuthCubit.get(context).oldPassword,
                                controller: oldPasswordController,
                                suffixIcon: IconButton(
                                    focusNode: FocusNode(skipTraversal: true),
                                    icon: Icon(AuthCubit.get(context).suffix2,
                                        color: Colors.black),
                                    onPressed: () {
                                      AuthCubit.get(context)
                                          .oldPasswordVisibility();
                                    }),
                                validator: (String? value) {
                                  if (value!.isEmpty) {
                                    return '⚠️ ${'Please enter current password'.tr()}';
                                  } else {
                                    return null;
                                  }
                                },
                                textInputAction: TextInputAction.next,
                                prefixIcon: const Icon(Icons.password,
                                    color: ColorManager.blueColor),
                                padding:
                                    EdgeInsets.only(bottom: 10.h, top: 50.h),
                                text: "كلمة المرور القديمة :",
                                fillColor: Colors.white,
                                colorText: ColorManager.brawnColor),
                          CustomTextFormField(
                              padding: EdgeInsets.only(bottom: 10.h),
                              hintText: "*********",
                              validator: (String? value) {
                                RegExp regex = RegExp(
                                    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');

                                if (value!.isEmpty) {
                                  return '⚠️ ${'Required'.tr()}';
                                } else if (value.length <= 7) {
                                  return 'يجب أن تكون كلمة المرور أكثر أو تساوى من 8'
                                      .tr();
                                } else if (!regex.hasMatch(value)) {
                                  return '⚠️ ${'Enter password contain'.tr()}';
                                } else {
                                  return null;
                                }
                              },
                              secure: AuthCubit.get(context).isPassword,
                              suffixIcon: IconButton(
                                  focusNode: FocusNode(skipTraversal: true),
                                  icon: Icon(AuthCubit.get(context).suffix,
                                      color: Colors.black),
                                  onPressed: () {
                                    AuthCubit.get(context)
                                        .changePasswordVisibility();
                                  }),
                              textInputAction: TextInputAction.next,
                              controller: passwordController,
                              prefixIcon: const Icon(Icons.password,
                                  color: ColorManager.blueColor),
                              hintColor: Colors.white,
                              text: "كلمة المرور الجديدة :",
                              fillColor: Colors.white,
                              colorText: ColorManager.brawnColor),
                          CustomTextFormField(
                              padding: EdgeInsets.only(bottom: 75.h),
                              hintText: "*********",
                              controller: confirmPasswordController,
                              validator: (value) {
                                if (value!.toString().isEmpty) {
                                  return '⚠️ ${'Required'.tr()}';
                                } else if (confirmPasswordController.text !=
                                    passwordController.text) {
                                  return '⚠️ ${'pass Didnt Same  pass'.tr()}';
                                }
                                return null;
                              },
                              secure: AuthCubit.get(context).isConfirmPassword,
                              suffixIcon: IconButton(
                                  focusNode: FocusNode(skipTraversal: true),
                                  icon: Icon(AuthCubit.get(context).suffix1,
                                      color: Colors.black),
                                  onPressed: () {
                                    AuthCubit.get(context)
                                        .changeConfirmPasswordVisibility();
                                  }),
                              prefixIcon: const Icon(Icons.password,
                                  color: ColorManager.blueColor),
                              borderColor: Colors.transparent,
                              hintColor: Colors.white,
                              text: "تأكيد كلمة المرور الجديدة :",
                              fillColor: Colors.white,
                              colorText: ColorManager.brawnColor),
                          if (widget.isForget!) SizedBox(height: 100.h),
                          (widget.isForget! && state is ResetPasswordLoading)
                              ? Center(
                                  child: CircularProgressIndicator(
                                      color: ColorManager.blueColor))
                              : state is ChangePasswordLoading
                                  ? Center(
                                      child: CircularProgressIndicator(
                                          color: ColorManager.blueColor))
                                  : CustomButton(
                                      text: "تاكيد",
                                      vertical: 18.h,
                                      onTap: () {
                                        if (_formKey.currentState!.validate()) {
                                          widget.isForget == true
                                              ? AuthCubit.get(
                                                      context)
                                                  .resetPassword(
                                                      confirmPasswordController
                                                          .text
                                                          .trim(),
                                                      passwordController.text
                                                          .trim(),
                                                      widget.reset_token,
                                                      context)
                                              : AuthCubit
                                                      .get(context)
                                                  .changePassword(
                                                      oldPasswordController
                                                          .text
                                                          .trim(),
                                                      passwordController.text
                                                          .trim(),
                                                      confirmPasswordController
                                                          .text
                                                          .trim(),
                                                      context);
                                        }
                                      },
                                    )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
