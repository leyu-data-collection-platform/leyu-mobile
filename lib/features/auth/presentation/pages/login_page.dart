import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:leyu_mobile/core/theme/app_colors.dart';
import 'package:leyu_mobile/core/widgets/button.dart';
import 'package:leyu_mobile/core/widgets/loading.dart';
import 'package:leyu_mobile/features/auth/presentation/widgets/logo_widget.dart';
import 'package:leyu_mobile/routes/app_routes.dart';
import '../../../../../core/utils/screen_size.dart';
import '../../../../../core/widgets/image.dart';
import '../../../../../core/widgets/input_box.dart';
import '../../../../core/widgets/language_changer.dart';
import '../controllers/auth_controller.dart';

class LoginPage extends StatelessWidget {
  final AuthController _authController = Get.find();

  final formKey = GlobalKey<FormState>();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final FocusNode _phoneNumberFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => PopScope(
      canPop: !_authController.isLoggingIn.value,
      child: Scaffold(
        backgroundColor: AppColors.background,
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: LoadingOverlayWidget(
            isLoading: [_authController.isLoggingIn],
            reason: _authController.loginLoadingReason,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: getScreenHeight(context)*0.025,),
                        Row(
                          children: [
                            InkWell(
                              onTap: () {
                                Get.back();
                              },
                              child: const Icon(Icons.arrow_back, size: 26),
                            ),
                            const Spacer(),
                            LanguageChanger()
                          ],
                        ),
                        SizedBox(height: getScreenHeight(context) * 0.02),
                        assetImageWidget("logo.png",scale: 1.5,),
                        SizedBox(height: getScreenHeight(context)*0.02,),
                        Text("auth.login.welcome".tr,style: const TextStyle(fontSize: 28,fontWeight: FontWeight.w900),),
                        SizedBox(height: getScreenHeight(context) * 0.01),
                        Text("auth.login.subtitle".tr,style: TextStyle(fontSize: 13,color: AppColors.textSecondary),),
                        SizedBox(height: getScreenHeight(context) * 0.02),
                        Form(
                          key: formKey,
                          child: Column(
                            children: [
                              InputBoxWidget(
                                inputType: InputType.phoneOrEmail,
                                label: "auth.login.identifier".tr,
                                placeHolder: "auth.login.identifier_placeholder".tr,
                                controller: _phoneNumberController,
                                focus: _phoneNumberFocusNode,
                                focusNext: _passwordFocusNode,
                                showLabel: true,
                              ),
                              SizedBox(height: 8),
                              InputBoxWidget(
                                inputType: InputType.password,
                                label: "auth.login.password".tr,
                                placeHolder: "auth.login.password_placeholder".tr,
                                controller: _passwordController,
                                focus: _passwordFocusNode,
                                showLabel: true,
                                shouldValidate: false,
                              ),
                              SizedBox(height: getScreenHeight(context)*0.005),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Get.toNamed(AppRoutes.forgotPassword);
                                    },
                                    child: Text(
                                      "auth.login.forgot_password".tr,
                                      style: const TextStyle(fontWeight: FontWeight.bold, decoration: TextDecoration.underline,color: AppColors.primary),
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(height: getScreenHeight(context)*0.01),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text("auth.login.no_account".tr),
                                  InkWell(
                                    onTap: () => _showSignUpMethodPicker(context),
                                    child: Text(
                                      "auth.login.sign_up".tr,
                                      style: const TextStyle(fontWeight: FontWeight.bold, decoration: TextDecoration.underline,color: AppColors.primary),
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: getScreenHeight(context)*0.03),
                        Obx(() => ButtonWidget(
                          text: "auth.login.button".tr,
                          loadingText: "auth.login.loading".tr,
                          fontSize: 16,
                          isLoading: _authController.isLoggingIn.value,
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              _authController.login(
                                  _phoneNumberController.text.trim(),
                                  _passwordController.text.trim()
                              );
                            }
                          },
                        )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ));
  }

  // Two registration paths exist: the original phone/OTP flow (still fully
  // intact -- see AppRoutes.register / RegisterPage) and email+password
  // (AppRoutes.registerProfile, added because Afro Message SMS credentials
  // were never configured for our own deployment). "Sign up" used to skip
  // straight to the email flow, silently dropping OTP as an option for every
  // new user -- even an operator who *does* configure real SMS credentials
  // would never see it offered. This picker restores it as a genuine choice.
  void _showSignUpMethodPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "auth.login.choose_signup_method".tr,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ButtonWidget(
                text: "auth.login.sign_up_with_phone".tr,
                onPressed: () {
                  Navigator.of(context).pop();
                  Get.toNamed(AppRoutes.register);
                },
              ),
              const SizedBox(height: 12),
              ButtonWidget(
                text: "auth.login.sign_up_with_email".tr,
                onPressed: () {
                  Navigator.of(context).pop();
                  Get.toNamed(AppRoutes.registerProfile);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
