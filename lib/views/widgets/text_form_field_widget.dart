import 'package:chatty/constants/colors.dart';
import 'package:flutter/material.dart';

class TextFormFieldWidget extends StatelessWidget {
  final bool? obscureText;
  final String? labelText, hintText;
  final Widget? suffixIcon, prefixIcon;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const TextFormFieldWidget({this.labelText, this.hintText, this.prefixIcon, required this.controller, this.validator, this.suffixIcon, this.obscureText, super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      obscureText: obscureText ?? false,
      cursorColor: AppColors.darkBlueColor,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.darkBlueColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.darkBlueColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.darkBlueColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.darkBlueColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.redColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.redColor),
        ),
      ),
    );
  }
}
// import 'package:chatty/constants/colors.dart';
// import 'package:flutter/material.dart';
//
// class TextFormFieldWidget extends StatelessWidget {
//   final String labelText;
//   final bool? obscureText;
//   final Widget prefixIcon;
//   final Widget? suffixIcon;
//   final TextEditingController controller;
//   final String? Function(String?)? validator;
//
//   const TextFormFieldWidget({required this.labelText, required this.prefixIcon, required this.controller, required this.validator, this.suffixIcon, this.obscureText, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       validator: validator,
//       controller: controller,
//       obscureText: obscureText ?? false,
//       cursorColor: AppColors.darkBlueColor,
//       decoration: InputDecoration(
//         labelText: labelText,
//         suffixIcon: suffixIcon,
//         prefixIcon: prefixIcon,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20),
//           borderSide: BorderSide(color: AppColors.darkBlueColor),
//         ),
//         disabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20),
//           borderSide: BorderSide(color: AppColors.darkBlueColor),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20),
//           borderSide: BorderSide(color: AppColors.darkBlueColor),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20),
//           borderSide: BorderSide(color: AppColors.darkBlueColor),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20),
//           borderSide: BorderSide(color: AppColors.redColor),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20),
//           borderSide: BorderSide(color: AppColors.redColor),
//         ),
//       ),
//     );
//   }
// }
