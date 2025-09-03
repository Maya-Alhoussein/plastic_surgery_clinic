// import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:graduation_project/core/constants/app_colors.dart';

import '../../validators/base_validator.dart';

class CustomTextField extends StatefulWidget {
  final double? width;
  final TextEditingController? controller;
  final EdgeInsets? padding;
  final EdgeInsets? contentPadding;
  final String? labelText;
  final String? initialValue;
  final String? hintText;
  final int? maxLines;
  final int? minLines;
  final TextInputType? keyboardType;
  final List<BaseValidator>? validators;
  final TextInputAction? textInputAction;
  final bool isPassword;
  final bool enabled;
  final bool readOnly;
  final TextAlign? textAlign;
  final TextInputFormatter? textInputFormatter;
  final VoidCallback? onTap;
  final void Function(String?)? onSave;
  final void Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextField(
      {super.key,
      @required this.controller,
      this.width,
      this.initialValue,
      this.padding,
      this.contentPadding,
      this.labelText,
      this.hintText,
      this.maxLines,
      this.minLines,
      this.keyboardType,
      this.textInputAction,
      this.isPassword = false,
      this.enabled = true,
      this.readOnly = false,
      this.validators,
      this.textAlign,
      this.textInputFormatter,
      this.onTap,
      this.onChanged,
      this.onSave,
      this.inputFormatters});

  @override
  CustomTextFieldState createState() => CustomTextFieldState();
}

class CustomTextFieldState extends State<CustomTextField> {
  bool visibility = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? 1.sw,
      decoration: BoxDecoration(
          // color: AppColors.secondary,
          borderRadius: BorderRadius.circular(25)),
      child: TextFormField(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onChanged: widget.onChanged,
        cursorColor: AppColors.primary,
        readOnly: widget.readOnly,
        enabled: widget.enabled,
        initialValue: widget.initialValue,
        maxLines: widget.maxLines,
        minLines: widget.minLines,
        onFieldSubmitted: widget.onSave,
        onTap: widget.onTap,
        inputFormatters: widget.inputFormatters,
        controller: widget.controller,
        keyboardType: widget.isPassword
            ? TextInputType.visiblePassword
            : widget.keyboardType,
        obscureText: widget.isPassword ? visibility : false,
        textInputAction: widget.textInputAction ?? TextInputAction.done,
        decoration: InputDecoration(
          // filled: true,
          // fillColor: AppColors.secondary,
          errorStyle: const TextStyle(
              color: AppColors.red, fontSize: 12, fontWeight: FontWeight.bold),
          border: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.secondary),
              borderRadius: BorderRadius.circular(25)),
          focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.primary),
              borderRadius: BorderRadius.circular(25)),
          errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.red),
              borderRadius: BorderRadius.circular(25)),

          enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.secondary),
              borderRadius: BorderRadius.circular(25)),
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    visibility ? Icons.visibility : Icons.visibility_off,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      visibility = !visibility;
                    });
                  },
                )
              : const SizedBox.shrink(),
          labelText: widget.labelText,
          hintText: widget.hintText,
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 16),
          contentPadding: widget.contentPadding ??
              const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 15,
              ),
        ),
        validator: (value) {
          return BaseValidator.validateValue(
            value!,
            [...?widget.validators],
            true,
          );
        },
      ),
    );
  }
}
