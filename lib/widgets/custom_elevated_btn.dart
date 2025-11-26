import 'package:flutter/material.dart';
import 'package:to_do_application/core/utils/app_colors.dart';

class CustomElevatedButton extends StatefulWidget {
  final Function()? onPress;
  final Color? buttonColor;
  final double? elevation;
  final Widget buttonContent;
  final bool? disableButton;
  final BorderSide? border;
  final double? width;
  final double? height;
  final double? borderRadius;
  const CustomElevatedButton({
    super.key,
    required this.onPress,
    required this.buttonContent,
    this.buttonColor,
    this.elevation,
    this.border,
    this.disableButton,
    this.height,
    this.borderRadius,
    this.width,
  });

  @override
  State<CustomElevatedButton> createState() => _CustomElevatedButtonState();
}

class _CustomElevatedButtonState extends State<CustomElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: ElevatedButton(
        style: ButtonStyle(
          elevation: WidgetStateProperty.all(widget.elevation),
          backgroundColor: WidgetStateProperty.all<Color>(
            widget.buttonColor ?? AppColors.primaryColor,
          ),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              side: widget.border ?? BorderSide.none,
              borderRadius: BorderRadius.circular(widget.borderRadius ?? 6.0),
            ),
          ),
        ),
        onPressed: widget.disableButton == true ? null : widget.onPress,
        child: widget.buttonContent,
      ),
    );
  }
}
