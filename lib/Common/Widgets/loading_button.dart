import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_todo_app/Config/app_theme.dart';

class LoadingButton extends StatelessWidget {
  final double height;
  final double width;
  final FontWeight weight;
  final Color buttoncolor;
  final Color textcolor;
  final bool isWhite;
  const LoadingButton({
    super.key,
    this.height = 54,
    this.width = double.infinity,
    this.weight = FontWeight.w500,
    this.buttoncolor = AppTheme.submitButtonColor,
    this.textcolor = AppTheme.white,
    this.isWhite = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: ButtonStyle(
        overlayColor: WidgetStateColor.resolveWith((Set<WidgetState> states) {
          if (states.contains(WidgetState.pressed)) {
            return Colors.transparent;
          }
          return Colors.transparent;
        }),
        padding: WidgetStatePropertyAll(EdgeInsets.zero),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: WidgetStatePropertyAll(Size.zero),
      ),
      onPressed: () {},
      child: Container(
        height: height.h,
        width: width.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: buttoncolor,
          border: Border.all(color: AppTheme.submitButtonColor),
        ),
        child: Center(
          child: Center(
            child: SizedBox(
              height: 25.h,
              width: 25.w,
              child: CircularProgressIndicator(
                color: isWhite ? AppTheme.primaryColor : Colors.white,
                strokeWidth: 2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
