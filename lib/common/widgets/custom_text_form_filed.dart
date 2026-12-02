import 'package:evently/common/app_text_style.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';

class CustomTextFormFiled extends StatefulWidget {
  const CustomTextFormFiled({
    super.key,
    required this.label,
    required this.prefixIcon,
    this.isPassword = false,
    this.validator,
    this.controller,
  });

  final String? label;
  final String prefixIcon;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  @override
  State<CustomTextFormFiled> createState() => _CustomTextFormFiledState();
}

class _CustomTextFormFiledState extends State<CustomTextFormFiled> {
  late bool passwordenabled = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: widget.controller,
        onTapOutside: (event) {
          FocusScope.of(context).unfocus();
        },
        obscureText: passwordenabled,
        validator: widget.validator,
        decoration: InputDecoration(
          labelText: widget.label,
          contentPadding: EdgeInsets.all(2),
          labelStyle: Theme.of(context).textTheme.labelMedium!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SvgPicture.asset(
              widget.prefixIcon,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.onSurface,
                BlendMode.srcIn,
              ),
            ),
          ),
          suffixIcon: widget.isPassword
              ? InkWell(
                  onTap: () {
                    passwordenabled = !passwordenabled;
                    setState(() {});
                  },
                  child: Icon(
                    passwordenabled
                        ? Icons.visibility_off_outlined
                        : Icons.remove_red_eye_outlined,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                )
              : null,
          errorStyle: AppTextStyle.stylew40014(color: AppColors.errorcolor),
          border: _buildBorder(),
          enabledBorder: _buildBorder(),
          focusedBorder: _buildBorder(),
          errorBorder: _buildBorder(color: AppColors.errorcolor),
          focusedErrorBorder: _buildBorder(color: AppColors.errorcolor),
        ),
      ),
    );
  }

  InputBorder _buildBorder({Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color ?? Theme.of(context).hintColor),
    );
  }
}
