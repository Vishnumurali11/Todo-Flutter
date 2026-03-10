import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_todo_app/Common/Widgets/submit_button.dart';
import 'package:flutter_todo_app/Config/app_theme.dart';
import 'package:flutter_todo_app/Core/Utils/ui_helper.dart';
import 'package:flutter_todo_app/Features/Home/Cubit/Todo%20Lists/todo_lists_cubit.dart';
import 'package:flutter_todo_app/Features/Manage%20Users/Model/todo_list_model.dart';
import 'package:flutter_todo_app/Features/Manage%20Users/View/add_user_screen.dart';
import 'package:get/get.dart';

class TodoItem extends StatelessWidget {
  const TodoItem({super.key, required this.todos});

  final Todo todos;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Title: ${todos.title}',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                6.verticalSpace,
                Text(
                  'Task: ${todos.task}',
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: 13.sp, color: Colors.grey),
                ),
                6.verticalSpace,

                Text(
                  todos.status == 0 ? 'Not Completed' : 'Completed',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: todos.status == 0
                        ? AppTheme.cancelled
                        : AppTheme.submitButtonColor,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: () async {
                  await Get.to(
                    AddUserScreen(
                      isEdit: true,
                      title: todos.title,
                      description: todos.task,
                      status: todos.status,
                      id: todos.id,
                    ),
                  );
                  context.read<TodoListsCubit>().fetchTodos();
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(5.r),
                    child: Icon(Icons.edit, size: 20.h, color: AppTheme.white),
                  ),
                ),
              ),
              10.horizontalSpace,
              TextButton(
                onPressed: () {
                  Get.dialog(
                    Dialog(
                      backgroundColor: AppTheme.white,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 30.h,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Do You Want to Delete This Task?',
                              style: TextStyle(
                                color: AppTheme.black,
                                fontSize: 15.sp,
                                fontVariations: [FontVariation('wght', 900)],
                              ),
                            ),
                            20.verticalSpace,
                            Row(
                              children: [
                                Expanded(
                                  child: SubmitButton(
                                    label: 'Cancel',
                                    onpressed: () {
                                      UiHelper.closeLoadingDialog();
                                    },
                                  ),
                                ),
                                15.horizontalSpace,
                                Expanded(
                                  child: SubmitButton(
                                    label: 'Delete',
                                    buttoncolor: AppTheme.cancelled,
                                    buttonBorder: AppTheme.cancelled,
                                    onpressed: () {
                                      UiHelper.closeLoadingDialog();
                                      context.read<TodoListsCubit>().deleteTodo(
                                        todos.id,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.cancelled,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(5.r),
                    child: Icon(
                      Icons.delete,
                      size: 20.h,
                      color: AppTheme.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
