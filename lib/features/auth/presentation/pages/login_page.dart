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

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final AuthController _authController = Get.find();
  final formKey = GlobalKey<FormState>();

  // Phone login controllers
  final TextEditingController _phoneController = TextEditingController();
  CountryCode _selectedCountry = kCountryCodes.first; // default: Ethiopia

  // Email login controller
  final TextEditingController _emailController = TextEditingController();

  // Shared
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _identifierFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  // Toggle: true = email, false = phone
  bool _useEmail = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _identifierFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  /// Returns the username string to send to the API.
  /// For phone: prepends the selected country dial code.
  /// For email: returns the email directly.
  String get _username {
    if (_useEmail) return _emailController.text.trim();
    return '${_selectedCountry.dialCode}${_phoneController.text.trim()}';
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => PopScope(
          canPop: !_authController.isLoggingIn.value,
          child: Scaffold(
            backgroundColor: AppColors.appBgColor,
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
                            SizedBox(height: getScreenHeight(context) * 0.025),
                            Row(
                              children: [
                                InkWell(
                                  onTap: () => Get.back(),
                                  child: const Icon(Icons.arrow_back, size: 26),
                                ),
                                const Spacer(),
                                LanguageChanger(),
                              ],
                            ),
                            SizedBox(height: getScreenHeight(context) * 0.02),
                            assetImageWidget("logo.png", scale: 1.5),
                            SizedBox(height: getScreenHeight(context) * 0.02),
                            Text(
                              "auth.login.welcome".tr,
                              style: const TextStyle(
                                  fontSize: 28, fontWeight: FontWeight.w900),
                            ),
                            SizedBox(height: getScreenHeight(context) * 0.01),
                            Text(
                              "auth.login.subtitle".tr,
                              style: const TextStyle(
                                  fontSize: 13, color: Colors.black54),
                            ),
                            SizedBox(height: getScreenHeight(context) * 0.02),

                            // ── Phone / Email toggle chips ────────────────
                            Row(
                              children: [
                                _LoginToggleChip(
                                  label: 'auth.login.use_phone'.tr,
                                  selected: !_useEmail,
                                  onTap: () =>
                                      setState(() => _useEmail = false),
                                ),
                                const SizedBox(width: 8),
                                _LoginToggleChip(
                                  label: 'auth.login.use_email'.tr,
                                  selected: _useEmail,
                                  onTap: () =>
                                      setState(() => _useEmail = true),
                                ),
                              ],
                            ),
                            SizedBox(height: getScreenHeight(context) * 0.015),

                            Form(
                              key: formKey,
                              child: Column(
                                children: [
                                  // ── Phone OR email field ─────────────────
                                  if (!_useEmail)
                                    PhoneInputBoxWidget(
                                      controller: _phoneController,
                                      focus: _identifierFocusNode,
                                      focusNext: _passwordFocusNode,
                                      placeHolder:
                                          "auth.login.phone_placeholder".tr,
                                      showLabel: true,
                                      onCountryChanged: (country) =>
                                          setState(
                                              () => _selectedCountry = country),
                                    )
                                  else
                                    InputBoxWidget(
                                      inputType: InputType.email,
                                      label: "auth.login.email".tr,
                                      placeHolder:
                                          "auth.login.email_placeholder".tr,
                                      controller: _emailController,
                                      focus: _identifierFocusNode,
                                      focusNext: _passwordFocusNode,
                                      showLabel: true,
                                    ),

                                  const SizedBox(height: 8),
                                  InputBoxWidget(
                                    inputType: InputType.password,
                                    label: "auth.login.password".tr,
                                    placeHolder:
                                        "auth.login.password_placeholder".tr,
                                    controller: _passwordController,
                                    focus: _passwordFocusNode,
                                    showLabel: true,
                                    shouldValidate: false,
                                  ),
                                  SizedBox(
                                      height:
                                          getScreenHeight(context) * 0.005),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap: () => Get.toNamed(
                                            AppRoutes.forgotPassword),
                                        child: Text(
                                          "auth.login.forgot_password".tr,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              decoration:
                                                  TextDecoration.underline,
                                              color: AppColors.primary),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                      height:
                                          getScreenHeight(context) * 0.01),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text("auth.login.no_account".tr),
                                      InkWell(
                                        onTap: () =>
                                            Get.toNamed(AppRoutes.register),
                                        child: Text(
                                          "auth.login.sign_up".tr,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              decoration:
                                                  TextDecoration.underline,
                                              color: AppColors.primary),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: getScreenHeight(context) * 0.03),
                            Obx(() => ButtonWidget(
                                  text: "auth.login.button".tr,
                                  loadingText: "auth.login.loading".tr,
                                  fontSize: 16,
                                  isLoading: _authController.isLoggingIn.value,
                                  onPressed: () {
                                    if (formKey.currentState!.validate()) {
                                      _authController.login(
                                        _username,
                                        _passwordController.text.trim(),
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
}

/// Small animated toggle chip for switching between Phone and Email login.
class _LoginToggleChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _LoginToggleChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.inputBgColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColors.primary : Colors.grey.shade300,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : Colors.grey.shade700,
          ),
        ),
      ),
    );
  }
}
