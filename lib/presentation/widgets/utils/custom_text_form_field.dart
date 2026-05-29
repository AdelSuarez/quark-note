import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextFormField extends StatelessWidget {
  final String? initialValue;
  final String? label;
  final String? hint;
  final TextInputType? keyboardType;
  final String? errorMessage;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final bool obscureText;
  final IconData? suffixIcon;
  final IconData? prefixIcon;
  final VoidCallback? onSuffixPressed;
  final bool? enabledCapitalization;
  final TextEditingController? controller;
  final bool? readOnly;
  final bool? isInt;

  const CustomTextFormField({
    super.key,
    this.label,
    this.hint,
    this.errorMessage,
    this.onChanged,
    this.validator,
    this.obscureText = false,
    this.initialValue,
    this.keyboardType,
    this.suffixIcon,
    this.prefixIcon,
    this.onSuffixPressed,
    this.enabledCapitalization = true,
    this.controller,
    this.readOnly = false,
    this.isInt = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly ?? false,
      controller: controller,
      textCapitalization: enabledCapitalization!
          ? TextCapitalization.sentences
          : TextCapitalization.none,
      initialValue: controller != null ? null : initialValue,
      keyboardType: keyboardType,
      onChanged: onChanged,
      validator: validator,
      obscureText: obscureText,

      maxLines: obscureText
          ? 1
          : (keyboardType == TextInputType.multiline ? 5 : 1),
      maxLength: keyboardType == TextInputType.multiline ? 1000 : null,
      inputFormatters: [if (isInt!) FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        label: label != null ? Text(label!) : null,
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey),

        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        suffixIcon: suffixIcon != null
            ? (onSuffixPressed != null
                  ? IconButton(
                      onPressed: onSuffixPressed,
                      icon: Icon(suffixIcon),
                    )
                  : Icon(suffixIcon))
            : null,

        suffixIconColor: Colors.grey,
        prefixIconColor: Colors.grey,

        errorText: errorMessage,
      ),
    );
  }
}
