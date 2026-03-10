import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_todo_app/Config/app_images.dart';
import 'package:flutter_todo_app/Config/app_theme.dart';
import 'package:get/get.dart';

class PrimaryAppbar extends StatelessWidget implements PreferredSizeWidget {
  const PrimaryAppbar({
    super.key,
    required this.title,
    this.isleading = false,
    this.fromDashboard = false,
    this.actions,
    this.leading,
    this.onBack,
  });

  final String title;
  final bool isleading;
  final bool fromDashboard;
  final List<Widget>? actions;
  final Widget? leading;
  final Function()? onBack;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 100.sp,
      backgroundColor: Theme.of(context).colorScheme.primary,
      centerTitle: true,
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          color: AppTheme.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevation: 4,
      automaticallyImplyLeading: isleading,
      leading: !isleading
          ? leading ??
                IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Image.asset(
                    AppImages.backbutton,
                    height: 36.sp,
                    width: 36.sp,
                  ),
                )
          : null,
      actions: actions,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 25.sp);
}
