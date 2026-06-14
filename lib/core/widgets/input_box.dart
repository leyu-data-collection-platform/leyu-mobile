import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:leyu_mobile/core/theme/app_colors.dart';
import 'package:leyu_mobile/core/widgets/image.dart';

import '../utils/screen_size.dart';

// ---------------------------------------------------------------------------
// CountryCode model — used by PhoneInputBoxWidget
// ---------------------------------------------------------------------------
class CountryCode {
  final String name;
  final String flag;      // emoji flag
  final String dialCode;
  final int minDigits;
  final int maxDigits;

  const CountryCode({
    required this.name,
    required this.flag,
    required this.dialCode,
    required this.minDigits,
    required this.maxDigits,
  });
}

/// Supported country codes. Add more as the platform expands internationally.
const List<CountryCode> kCountryCodes = [
  CountryCode(name: 'Ethiopia',       flag: '🇪🇹', dialCode: '+251', minDigits: 9,  maxDigits: 9),
  CountryCode(name: 'India',          flag: '🇮🇳', dialCode: '+91',  minDigits: 10, maxDigits: 10),
  CountryCode(name: 'United States',  flag: '🇺🇸', dialCode: '+1',   minDigits: 10, maxDigits: 10),
  CountryCode(name: 'United Kingdom', flag: '🇬🇧', dialCode: '+44',  minDigits: 10, maxDigits: 10),
  CountryCode(name: 'Kenya',          flag: '🇰🇪', dialCode: '+254', minDigits: 9,  maxDigits: 9),
  CountryCode(name: 'Nigeria',        flag: '🇳🇬', dialCode: '+234', minDigits: 10, maxDigits: 10),
  CountryCode(name: 'Ghana',          flag: '🇬🇭', dialCode: '+233', minDigits: 9,  maxDigits: 9),
  CountryCode(name: 'Uganda',         flag: '🇺🇬', dialCode: '+256', minDigits: 9,  maxDigits: 9),
  CountryCode(name: 'Tanzania',       flag: '🇹🇿', dialCode: '+255', minDigits: 9,  maxDigits: 9),
  CountryCode(name: 'South Africa',   flag: '🇿🇦', dialCode: '+27',  minDigits: 9,  maxDigits: 9),
  CountryCode(name: 'Germany',        flag: '🇩🇪', dialCode: '+49',  minDigits: 10, maxDigits: 11),
  CountryCode(name: 'France',         flag: '🇫🇷', dialCode: '+33',  minDigits: 9,  maxDigits: 9),
  CountryCode(name: 'Canada',         flag: '🇨🇦', dialCode: '+1',   minDigits: 10, maxDigits: 10),
  CountryCode(name: 'Australia',      flag: '🇦🇺', dialCode: '+61',  minDigits: 9,  maxDigits: 9),
  CountryCode(name: 'UAE',            flag: '🇦🇪', dialCode: '+971', minDigits: 9,  maxDigits: 9),
];

enum InputType{
  text,password,email,confirmPass,money,number,other
}

String? validateInput(String? value,String label,{bool shouldValidate = true}) {
  if(!shouldValidate){
    return null;
  }
  if (value == null || value.isEmpty || value.isBlank!) {
    return 'validation.field_required'.trParams({'field': label});
  }
  return null;
}

String? validatePassword(String? value,String label , {bool shouldValidate = true}) {
  if (value == null || value.isEmpty || value.isBlank!) {
    return 'validation.field_required'.trParams({'field': label});
  }
  if(shouldValidate && value.length < 8) {
    return 'validation.password_min_8'.trParams({'field': label});
  }
  if (shouldValidate && !RegExp(r'^(?=.*[A-Z])').hasMatch(value)) {
    return 'validation.password_uppercase'.trParams({'field': label});
  }
  if (shouldValidate && !RegExp(r'^(?=.*[a-z])').hasMatch(value)) {
    return 'validation.password_lowercase'.trParams({'field': label});
  }
  if (shouldValidate && !RegExp(r'^(?=.*[0-9])').hasMatch(value)) {
    return 'validation.password_number'.trParams({'field': label});
  }
  if (shouldValidate && !RegExp(r'^(?=.*[!@#$%^&*()_+{}:"<>?])').hasMatch(value)) {
    return 'validation.password_special'.trParams({'field': label});
  }
  return null;
}

String? validateConfirmPass(String? value ,String label, TextEditingController pass) {
  if (value == null || value.isEmpty|| value.isBlank!) {
    return 'validation.confirm_password_required'.tr;
  }
  if(value != pass.text){
    return 'validation.passwords_not_match'.tr;
  }
  return null;
}

String? validatePhone(String? value, {CountryCode? country}) {
  if (value == null || value.isEmpty || value.isBlank!) {
    return 'validation.phone_required'.tr;
  }
  final selected = country ?? kCountryCodes.first; // default: Ethiopia
  final digitsOnly = RegExp(r'^[0-9]+$');
  if (!digitsOnly.hasMatch(value)) {
    return 'validation.phone_format_incorrect'.tr;
  }
  if (value.length < selected.minDigits || value.length > selected.maxDigits) {
    return 'validation.phone_digit_count'
        .trParams({'count': selected.maxDigits.toString()});
  }
  return null;
}

String? validateEmail(String? value){
  if (value == null || value.isEmpty || value.isBlank!) {
    return null;
  }

  // Regular expression for validating an Email
  String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  RegExp regex = RegExp(pattern);

  if (!regex.hasMatch(value)) {
    return 'validation.invalid_email_format'.tr;
  }
  return null;
}

String? validateNumber(String? value, String label) {
  if (value == null || value.isEmpty || value.isBlank!) {
    return 'validation.field_required'.trParams({'field': label});
  }

  // Try to parse the string as a number
  final number = double.tryParse(value);
  if (number == null) {
    return '$label ${'validation.is_not_number'.tr}';
  }

  return null;
}

class InputBoxWidget extends StatefulWidget {
  InputType inputType;
  String label;
  String? placeHolder;
  TextEditingController controller;
  FocusNode? focus;
  FocusNode? focusNext;
  EdgeInsets? padding;
  TextEditingController? pass;
  VoidCallback? onEnter;
  bool showLabel;
  bool isOptional;
  int maxLines;
  double? height;
  double borderRadius;
  bool shouldValidate;
  bool enabled;

  InputBoxWidget({super.key,
    required this.inputType,
    required this.label,
    required this.controller,
    this.focus,
    this.focusNext,
    this.padding,
    this.pass,
    this.onEnter,
    this.showLabel = false,
    this.placeHolder,
    this.isOptional = false,
    this.maxLines = 1,
    this.height,
    this.borderRadius = 18.0,
    this.shouldValidate = true,
    this.enabled = true,
  });

  @override
  State<InputBoxWidget> createState() => _InputBoxWidgetState();
}

class _InputBoxWidgetState extends State<InputBoxWidget> {

  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    final isPasswordField = widget.inputType == InputType.password || widget.inputType == InputType.confirmPass;

    return Container(
      padding: widget.padding ?? const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.showLabel
              ? Padding(
                  padding: const EdgeInsets.only(left: 8.0,bottom: 3.0),
                  child: Row(
                    children: [
                      Text(
                        widget.label,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      !widget.isOptional
                          ? const Text(
                              " *",
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: AppColors.red),
                            )
                          : Container(),
                    ],
                  ),
                )
              : Container(),
          TextFormField(
            controller: widget.controller,
            focusNode: widget.focus,
            enabled: widget.enabled,
            keyboardType: _getKeyboardType(widget.inputType),
            obscureText: isPasswordField && !isPasswordVisible,
            maxLines: widget.maxLines,
            style: const TextStyle(fontSize: 15),
            cursorColor: AppColors.primary,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            onFieldSubmitted: (value) {
              if (widget.focusNext != null) {
                FocusScope.of(context).requestFocus(widget.focusNext);
                Scrollable.ensureVisible(widget.focusNext!.context!, alignment: 0.5);
              } else {
                FocusScope.of(context).unfocus();
                widget.onEnter?.call();
              }
            },
            validator: (value) => _getValidator(widget.inputType, value),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.inputBgColor,
              hintText: widget.placeHolder ?? 'validation.enter_field'.trParams({'field': widget.label}),
              hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
              errorStyle: const TextStyle(fontSize:10, color: AppColors.red),
              suffixIcon: isPasswordField
                  ? IconButton(
                icon: Icon(
                  size: 20,
                  isPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: const Color(0xFF79747E),
                ),
                onPressed: () => setState(() => isPasswordVisible = !isPasswordVisible),
              )
                  : null,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.primary),
                borderRadius: BorderRadius.circular(widget.borderRadius),
              ),
              enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(widget.borderRadius)),
              errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.red),
                borderRadius: BorderRadius.circular(widget.borderRadius),
              ),
              border: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(widget.borderRadius)),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.red),
                borderRadius: BorderRadius.circular(widget.borderRadius),
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconData(InputType type) {
    switch (type) {
      case InputType.password:
      case InputType.confirmPass:
        return Icons.lock_outline;
      case InputType.money:
        return Icons.monetization_on_outlined;
      case InputType.number:
        return Icons.numbers;
      case InputType.other:
      default:
        return Icons.library_add_check_outlined;
    }
  }

  TextInputType _getKeyboardType(InputType type) {
    switch (type) {
      case InputType.number:
      case InputType.money:
        return const TextInputType.numberWithOptions(signed: true);
      default:
        return TextInputType.text;
    }
  }

  String? _getValidator(InputType type, String? value) {
    switch (type) {
      case InputType.text:
        return widget.isOptional ? null : validateInput(value, widget.label,shouldValidate: widget.shouldValidate);
      case InputType.password:
        return validatePassword(value, widget.label , shouldValidate: widget.shouldValidate);
      case InputType.confirmPass:
        return validateConfirmPass(value, "Confirm Password", widget.pass!);
      case InputType.email:
        return validateEmail(value);
      case InputType.money:
      case InputType.number:
        return widget.isOptional ? null : validateNumber(value, widget.label);
      case InputType.other:
        return widget.isOptional ? null : validateInput(value, widget.label);
    }
  }


}


class SearchInputBoxWidget extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  double height;
  double radius;
  String label = "Search";
  VoidCallback onChange;

  SearchInputBoxWidget({
    super.key,
    required this.controller,
    this.focusNode,
    required this.onChange,
    this.height = 50,
    this.radius = 70,
    this.label = "Search",});


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: height,
          margin: const EdgeInsets.only(top: 0),
          child: ClipRRect(
            child:TextFormField(
              keyboardType: TextInputType.text,
              controller: controller,
              focusNode: focusNode,
              style: const TextStyle(fontSize: 15),
              textAlignVertical: TextAlignVertical.center,
              cursorColor: Colors.black,
              onChanged: (String changedText) {
                onChange();
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: label,
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search,color: Colors.black,),
                contentPadding: const EdgeInsets.only(left: 20),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppColors.primary),
                  borderRadius: BorderRadius.circular(radius),
                ),
                enabledBorder: OutlineInputBorder(
                    borderSide:  const BorderSide(color: AppColors.primary),
                    borderRadius: BorderRadius.circular(radius)),
                border: InputBorder.none,
              ),
              onFieldSubmitted: ((value) {
                onChange();
              }),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// PhoneInputBoxWidget — now supports multiple country codes
// Previously hardcoded to Ethiopia (+251) only, blocking international users.
// ---------------------------------------------------------------------------
class PhoneInputBoxWidget extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode? focus;
  final FocusNode? focusNext;
  final String? placeHolder;
  final double height;
  final double radius;
  final String label;
  final bool showLabel;
  final bool enabled;
  /// Callback when user changes country — exposes the full dial code
  /// so the caller can prepend it before sending to the API.
  final ValueChanged<CountryCode>? onCountryChanged;

  const PhoneInputBoxWidget({
    super.key,
    required this.controller,
    this.focus,
    this.focusNext,
    this.placeHolder,
    this.height = 50,
    this.radius = 16,
    this.label = "Phone Number",
    this.showLabel = true,
    this.enabled = true,
    this.onCountryChanged,
  });

  @override
  State<PhoneInputBoxWidget> createState() => _PhoneInputBoxWidgetState();
}

class _PhoneInputBoxWidgetState extends State<PhoneInputBoxWidget> {
  CountryCode _selected = kCountryCodes.first; // default: Ethiopia

  void _showCountryPicker() async {
    final result = await showModalBottomSheet<CountryCode>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _CountryPickerSheet(selected: _selected),
    );
    if (result != null && result.dialCode != _selected.dialCode) {
      setState(() => _selected = result);
      widget.onCountryChanged?.call(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.showLabel) ...[
          Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Row(
              children: [
                Text(widget.label,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold)),
                const Text(" *",
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        color: AppColors.red)),
              ],
            ),
          ),
          const SizedBox(height: 3),
        ],
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Country selector — tappable, opens bottom-sheet picker
            GestureDetector(
              onTap: widget.enabled ? _showCountryPicker : null,
              child: Container(
                height: widget.height,
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                margin: const EdgeInsets.only(right: 7.5),
                decoration: BoxDecoration(
                  color: AppColors.inputBgColor,
                  borderRadius: BorderRadius.circular(widget.radius),
                ),
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(_selected.flag,
                          style: const TextStyle(fontSize: 18)),
                      const SizedBox(width: 6),
                      Text(_selected.dialCode,
                          style: const TextStyle(fontSize: 14)),
                      if (widget.enabled)
                        const Icon(Icons.arrow_drop_down,
                            size: 18, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            ),
            // Phone number input field
            Expanded(
              child: TextFormField(
                keyboardType: TextInputType.phone,
                controller: widget.controller,
                enabled: widget.enabled,
                focusNode: widget.focus,
                style: const TextStyle(fontSize: 15),
                textAlignVertical: TextAlignVertical.center,
                autovalidateMode: AutovalidateMode.onUnfocus,
                cursorColor: Colors.black,
                validator: (value) =>
                    validatePhone(value, country: _selected),
                onFieldSubmitted: (value) {
                  if (widget.focusNext != null) {
                    FocusScope.of(context).requestFocus(widget.focusNext);
                    Scrollable.ensureVisible(
                        widget.focusNext!.context!,
                        alignment: 0.5);
                  } else {
                    FocusScope.of(context).unfocus();
                  }
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.inputBgColor,
                  hintText: widget.placeHolder ?? 'validation.enter_phone'.tr,
                  hintStyle:
                      const TextStyle(color: Colors.grey, fontSize: 14),
                  contentPadding: const EdgeInsets.only(left: 20),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.primary),
                    borderRadius: BorderRadius.circular(widget.radius),
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderSide:
                          const BorderSide(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(widget.radius)),
                  errorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.red),
                    borderRadius: BorderRadius.circular(widget.radius),
                  ),
                  border: OutlineInputBorder(
                      borderSide:
                          const BorderSide(color: Colors.transparent),
                      borderRadius: BorderRadius.circular(widget.radius)),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: AppColors.red),
                    borderRadius: BorderRadius.circular(widget.radius),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Private bottom-sheet country picker used by PhoneInputBoxWidget
// ---------------------------------------------------------------------------
class _CountryPickerSheet extends StatefulWidget {
  final CountryCode selected;
  const _CountryPickerSheet({required this.selected});

  @override
  State<_CountryPickerSheet> createState() => _CountryPickerSheetState();
}

class _CountryPickerSheetState extends State<_CountryPickerSheet> {
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final filtered = kCountryCodes
        .where((c) =>
            c.name.toLowerCase().contains(_search.toLowerCase()) ||
            c.dialCode.contains(_search))
        .toList();

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      builder: (_, scrollController) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            Text('select_country'.tr,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                hintText: 'search_country'.tr,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(
                    vertical: 8, horizontal: 12),
              ),
              onChanged: (v) => setState(() => _search = v),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: filtered.length,
                itemBuilder: (_, i) {
                  final c = filtered[i];
                  final isSelected =
                      c.dialCode == widget.selected.dialCode &&
                      c.name == widget.selected.name;
                  return ListTile(
                    leading: Text(c.flag,
                        style: const TextStyle(fontSize: 24)),
                    title: Text(c.name),
                    trailing: Text(c.dialCode,
                        style: TextStyle(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.grey)),
                    selected: isSelected,
                    selectedTileColor:
                        AppColors.primary.withOpacity(0.08),
                    onTap: () => Navigator.pop(context, c),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
