import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_todo_app/Common/Widgets/primary_appbar.dart';
import 'package:flutter_todo_app/Common/Widgets/todo_item.dart';
import 'package:flutter_todo_app/Config/app_theme.dart';
import 'package:flutter_todo_app/Core/Utils/loading_shimmer.dart';
import 'package:flutter_todo_app/Core/Utils/ui_helper.dart';
import 'package:flutter_todo_app/Features/Home/Cubit/Todo%20Lists/todo_lists_cubit.dart';
import 'package:flutter_todo_app/Features/Manage%20Users/View/add_user_screen.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TodoListsCubit>().fetchTodos();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: SafeArea(
        top: false,
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            UiHelper.exitPopup(context);
          },
          child: Scaffold(
            appBar: PrimaryAppbar(
              title: 'Todo Lists',
              isleading: true,
              actions: [
                TextButton(
                  onPressed: () {
                    UiHelper.logoutPopup(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.submitButtonColor,
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 5.h,
                      ),
                      child: Text(
                        'Logout',
                        style: TextStyle(
                          color: AppTheme.white,
                          fontSize: 13.h,
                          fontVariations: [FontVariation('wght', 500)],
                        ),
                      ),
                    ),
                  ),
                ),
                15.horizontalSpace,
              ],
            ),
            body: BlocBuilder<TodoListsCubit, TodoListsState>(
              builder: (context, state) {
                if (state is TodoListsLoading) {
                  return SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 15.h,
                      ),
                      child: Column(
                        children: [
                          LoadingShimmer(
                            height: 80.h,
                            width: double.infinity.w,
                            radius: 12.r,
                          ),
                          15.verticalSpace,
                          LoadingShimmer(
                            height: 80.h,
                            width: double.infinity.w,
                            radius: 12.r,
                          ),
                          15.verticalSpace,
                          LoadingShimmer(
                            height: 80.h,
                            width: double.infinity.w,
                            radius: 12.r,
                          ),
                          15.verticalSpace,
                          LoadingShimmer(
                            height: 80.h,
                            width: double.infinity.w,
                            radius: 12.r,
                          ),
                          15.verticalSpace,
                          LoadingShimmer(
                            height: 80.h,
                            width: double.infinity.w,
                            radius: 12.r,
                          ),
                          15.verticalSpace,
                          LoadingShimmer(
                            height: 80.h,
                            width: double.infinity.w,
                            radius: 12.r,
                          ),
                          15.verticalSpace,
                          LoadingShimmer(
                            height: 80.h,
                            width: double.infinity.w,
                            radius: 12.r,
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (state is TodoListsError) {
                  return Center(
                    child: Text(
                      'No Tasks found',
                      style: TextStyle(fontSize: 12.sp, color: AppTheme.black),
                    ),
                  );
                } else if (state is TodoListsLoaded) {
                  final todos = state.todoList;
                  return todos.isEmpty
                      ? Center(
                          child: Text(
                            'No Tasks found',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppTheme.black,
                            ),
                          ),
                        )
                      : ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.only(
                                top: index == 0 ? 15.h : 0.h,
                                bottom: index == todos.length ? 15.h : 0.h,
                              ),
                              child: TodoItem(todos: todos[index]),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return 15.verticalSpace;
                          },
                          itemCount: todos.length,
                        );
                }
                return SizedBox.shrink();
              },
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () async {
                await Get.to(() => AddUserScreen());
                context.read<TodoListsCubit>().fetchTodos();
              },
              backgroundColor: AppTheme.submitButtonColor,
              child: Icon(Icons.add, size: 40.h, color: AppTheme.white),
            ),
          ),
        ),
      ),
    );
  }
}
