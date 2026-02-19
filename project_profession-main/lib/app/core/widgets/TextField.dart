import 'package:flutter/material.dart';


class Textfield extends StatelessWidget {
  final TextEditingController? TextController;
  final TextAlign? textAlign;
  final Color? color;
  final String? titl;
  final TextStyle? styletitl;
  final Widget? suffixIcon;
  final Widget? ico;
  final Widget? prefixIcon;
  final InputBorder? disabled_Border;
  final InputBorder? enabled_Border;
  final InputBorder? focused_Border;
  final InputBorder? focused_ErrorBorder;
  final InputBorder? error_Border;
  final String? Function(String?)? validator;
  final  TextInputType? keyboardType;
  final Function(String)? onChanged;
  final bool readOnly;
  final bool obscureText;
  final VoidCallback? onTap;
  final int? maxLines;
  const Textfield({
    this.TextController,
     this.textAlign,
     this.color,
    required this.titl,
     this.validator,
    this.styletitl,
    this.suffixIcon,
    this.prefixIcon,
    this.ico,
    this.disabled_Border,
    this.enabled_Border,
    this.focused_Border,
    this.error_Border,
    this.focused_ErrorBorder,
    this.keyboardType,
    this.onChanged,
    this.readOnly = false,
    this.obscureText = false,
    this.onTap,
    this.maxLines = 1,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextFormField(
        validator: validator,
        controller: TextController,
        keyboardType: keyboardType,
        textAlign: textAlign ?? TextAlign.start,
        readOnly: readOnly,
        obscureText: obscureText,
        maxLines: maxLines,
        onTap: onTap,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: titl,
          hintStyle: styletitl,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          icon: ico,
          filled: true,
          fillColor: color,
          disabledBorder: disabled_Border,
          enabledBorder: enabled_Border,
          focusedBorder: focused_Border,
          focusedErrorBorder: focused_ErrorBorder,
          errorBorder: error_Border,
        ),
      ),
    );
  }
}
