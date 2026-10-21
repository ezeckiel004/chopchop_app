import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../animations/scale_tap.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final Widget? icon;
  final double height;
  final double? width;
  final Color? backgroundColor;
  final Color? textColor;

  CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    dynamic icon,
    this.height = 56,
    this.width,
    this.backgroundColor,
    this.textColor,
  }) : icon = icon is IconData
            ? Icon(icon, color: isOutlined ? AppColors.primary : Colors.white, size: 20)
            : (icon as Widget?);

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ?? (isOutlined ? Colors.transparent : AppColors.primary);
    final fg = textColor ?? (isOutlined ? AppColors.primary : Colors.white);

    return ScaleTap(
      onTap: isLoading ? null : onPressed,
      child: Container(
        height: height,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(height / 2),
          border: isOutlined ? Border.all(color: AppColors.primary, width: 1.5) : null,
          boxShadow: isOutlined || onPressed == null
              ? null
              : [
                  BoxShadow(
                    color: (backgroundColor ?? AppColors.primary).withOpacity(0.35),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      icon!,
                      const SizedBox(width: 8),
                    ],
                    Text(
                      text,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: fg,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
