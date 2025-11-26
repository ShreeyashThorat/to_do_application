import 'package:flutter/material.dart';
import 'package:to_do_application/core/utils/app_colors.dart';

class CustomTextFormField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final Key? textFieldKey;
  final TextInputType? inputType;
  final Function(String)? onChange;
  final Function(String)? onSubmit;
  final int? maxLength;
  final bool? isObscure;
  final Widget? preffix;
  final Widget? suffix;
  final int? maxLines;
  final int? minLines;
  final bool readOnly;
  final double? radius;
  final double? verticalPadding;
  final bool autofocus;
  final Function()? onTap;
  final Color? fillColor;
  final bool? filled;
  final String? Function(String?)? validator;
  final bool? applyValidator;
  final Color? borderColor;
  final String? helperText;
  final TextStyle? helperTextStyle;
  final bool? border;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onChange,
    this.maxLength,
    this.isObscure = false,
    this.inputType,
    this.maxLines,
    this.minLines,
    this.suffix,
    this.preffix,
    this.radius,
    this.verticalPadding,
    this.onTap,
    this.autofocus = false,
    this.readOnly = false,
    this.fillColor,
    this.filled,
    this.validator,
    this.applyValidator,
    this.textFieldKey,
    this.onSubmit,
    this.borderColor,
    this.helperText,
    this.helperTextStyle,
    this.border = true,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool obscure = false;

  @override
  void initState() {
    setState(() {
      obscure = widget.isObscure!;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: widget.textFieldKey,
      maxLength: widget.maxLength,
      controller: widget.controller,
      obscureText: obscure,
      keyboardType: widget.inputType,
      onChanged: widget.onChange,
      maxLines: widget.isObscure == true ? 1 : widget.maxLines,
      minLines: widget.minLines ?? 1,
      readOnly: widget.readOnly,
      autofocus: widget.autofocus,
      style: const TextStyle(
        fontSize: 17,
        color: Colors.black,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        hintText: widget.hintText,
        helperText: widget.helperText,
        helperStyle:
            widget.helperTextStyle ??
            TextStyle(
              fontSize: 15,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w400,
            ),
        hintStyle: TextStyle(
          fontSize: 15,
          color: Colors.grey.shade500,
          fontWeight: FontWeight.w400,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(widget.radius ?? 6)),
          borderSide: BorderSide(
            color: widget.borderColor ?? AppColors.primaryColor,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(widget.radius ?? 6)),
          borderSide: BorderSide(
            color: widget.borderColor ?? AppColors.primaryColor,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(widget.radius ?? 6)),
          borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(widget.radius ?? 6)),
          borderSide: BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(widget.radius ?? 6)),
          borderSide: BorderSide(color: Colors.red, width: 1),
        ),
        fillColor: widget.fillColor,
        filled: widget.filled,
        isDense: true,
        contentPadding: EdgeInsets.symmetric(
          vertical: widget.verticalPadding ?? 12,
          horizontal: 15,
        ),
        prefixIcon: widget.preffix,
        suffixIcon:
            widget.isObscure == true
                ? IconButton(
                  onPressed: () {
                    setState(() {
                      obscure = !obscure;
                    });
                  },
                  splashColor: Colors.transparent,
                  icon:
                      obscure == true
                          ? Icon(
                            Icons.visibility_rounded,
                            color: Colors.grey.shade400,
                            size: 20,
                          )
                          : Icon(
                            Icons.visibility_off_rounded,
                            color: AppColors.textColor,
                            size: 20,
                          ),
                )
                : widget.suffix,
      ),
      cursorColor: AppColors.primaryColor,
      onTap: widget.onTap,
      validator:
          widget.validator == null && widget.applyValidator == true
              ? (value) {
                if (value!.trim().isEmpty) {
                  return 'Please Enter ${widget.hintText}';
                }
                return null;
              }
              : widget.validator,
      onSaved: (newValue) => widget.controller.text = newValue!,
      onFieldSubmitted: widget.onSubmit,
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
    );
  }
}

bool validateEmail(String email) {
  RegExp emailReg = RegExp(
    r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*$",
  );

  return emailReg.hasMatch(email);
}

bool validatePassword(String password) {
  RegExp passReg = RegExp(
    r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&.,;:_\-])[A-Za-z\d@$!%*?&.,;:_\-]{8,}$',
  );

  return passReg.hasMatch(password);
}
