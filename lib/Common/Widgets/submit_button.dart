import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_todo_app/Config/app_theme.dart';

class SubmitButton extends StatelessWidget {
  final String label;
  final double height;
  final double width;
  final FontWeight weight;
  final Color buttoncolor;
  final Color buttonBorder;
  final Color textcolor;
  final VoidCallback onpressed;
  const SubmitButton({
    super.key,
    required this.label,
    required this.onpressed,
    this.height = 54,
    this.width = double.infinity,
    this.weight = FontWeight.w500,
    this.buttonBorder = AppTheme.submitButtonColor,
    this.buttoncolor = AppTheme.submitButtonColor,
    this.textcolor = AppTheme.white,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: ButtonStyle(
        overlayColor: WidgetStateColor.resolveWith((Set<WidgetState> states) {
          if (states.contains(WidgetState.pressed)) {
            return Colors.transparent;
          }
          return Colors.transparent; // Default splash
        }),
        padding: WidgetStatePropertyAll(EdgeInsets.zero),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: WidgetStatePropertyAll(Size.zero),
      ),
      onPressed: onpressed,
      child: Container(
        height: height.h,
        width: width.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: buttoncolor,
          border: Border.all(color: buttonBorder),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontVariations: [FontVariation('wght', 700)],
              fontFamily: 'DMSans',
              color: textcolor,
              fontSize: 14.sp,
            ),
          ),
        ),
      ),
    );
  }
}
