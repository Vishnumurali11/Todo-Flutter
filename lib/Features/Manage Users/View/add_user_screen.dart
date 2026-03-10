import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_todo_app/Common/Widgets/primary_appbar.dart';
import 'package:flutter_todo_app/Common/Widgets/submit_button.dart';
import 'package:flutter_todo_app/Config/app_theme.dart';
import 'package:flutter_todo_app/Core/Utils/ui_helper.dart';
import 'package:flutter_todo_app/Features/Manage%20Users/Bloc/Add%20Or%20Edit%20User/add_edit_user_bloc.dart';
import 'package:flutter_todo_app/Features/Manage%20Users/Cubit/Radio%20Button/radio_button_cubit.dart';
import 'package:get/get.dart';

class AddUserScreen extends StatefulWidget {
  const AddUserScreen({
    super.key,
    this.isEdit = false,
    this.title = '',
    this.description = '',
    this.status = 0,
    this.id = '',
  });
  final bool isEdit;
  final String title;
  final String description;
  final int status;
  final String id;
  @override
  State<AddUserScreen> createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
  final titleController = TextEditingController();
  final titleFocus = FocusNode();
  final descriptionController = TextEditingController();
  final descriptionFocus = FocusNode();
  bool readOnly = false;
  List<String> status = ['Not Completed', 'Completed'];
  @override
  void initState() {
    super.initState();
    if (widget.isEdit) {
      titleController.text = widget.title;
      descriptionController.text = widget.description;
    }
    if (titleController.text.isEmpty) {
      titleFocus.requestFocus();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RadioButtonCubit>().selectVehicle(widget.status);
    });
  }

  void onSave(int status) {
    if (titleController.text.trim().isEmpty) {
      UiHelper.showToast("Please Enter Your Title");
      titleFocus.requestFocus();
      return;
    }

    if (descriptionController.text.trim().isEmpty) {
      UiHelper.showToast("Please Enter Your Task");
      descriptionFocus.requestFocus();
      return;
    }

    context.read<AddEditUserBloc>().add(
      RequestAddEditUserEvent(
        title: titleController.text.trim(),
        task: descriptionController.text.trim(),
        status: status,
        id: widget.id,
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    titleController.dispose();
    titleFocus.dispose();
    descriptionController.dispose();
    descriptionFocus.dispose();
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
        child: BlocConsumer<AddEditUserBloc, AddEditUserState>(
          listener: (context, state) {
            if (state is AddEditUserLoading) {
              UiHelper.showLoadingDialog();
              readOnly = true;
            } else if (state is AddEditUserSuccess) {
              UiHelper.closeLoadingDialog();
              readOnly = false;
              UiHelper.showToast(state.message);
              Get.back();
            } else if (state is AddEditUserError) {
              UiHelper.closeLoadingDialog();
              readOnly = false;
              UiHelper.showToast(state.error);
            }
          },
          builder: (context, state) {
            return Scaffold(
              appBar: PrimaryAppbar(title: 'Add/Edit User'),
              body: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 15.h,
                  ),
                  child: Column(
                    children: [
                      60.verticalSpace,
                      TextField(
                        controller: titleController,
                        focusNode: titleFocus,
                        readOnly: readOnly,
                        onTapOutside: UiHelper.tapout,
                        cursorColor: AppTheme.primaryColor,

                        style: TextStyle(
                          color: AppTheme.black,
                          fontVariations: [FontVariation('wght', 500)],
                          fontSize: 14.sp,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Enter Your Title',
                        ).applyDefaults(Theme.of(context).authTheme),
                      ),
                      20.verticalSpace,
                      TextField(
                        controller: descriptionController,
                        focusNode: descriptionFocus,
                        readOnly: readOnly,
                        onTapOutside: UiHelper.tapout,
                        cursorColor: AppTheme.primaryColor,
                        maxLines: null,
                        style: TextStyle(
                          color: AppTheme.black,
                          fontVariations: [FontVariation('wght', 500)],
                          fontSize: 14.sp,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Enter Your Task',
                        ).applyDefaults(Theme.of(context).authTheme),
                      ),
                      20.verticalSpace,
                      BlocBuilder<RadioButtonCubit, int>(
                        builder: (context, selectedstatus) {
                          return RadioGroup<int>(
                            groupValue: selectedstatus,
                            onChanged: (value) {
                              context.read<RadioButtonCubit>().selectVehicle(
                                value!,
                              );
                            },
                            child: Row(
                              children: List.generate(status.length, (index) {
                                return Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    InkWell(
                                      overlayColor:
                                          WidgetStateColor.resolveWith((
                                            Set<WidgetState> states,
                                          ) {
                                            if (states.contains(
                                              WidgetState.pressed,
                                            )) {
                                              return Colors.transparent;
                                            }
                                            return Colors.transparent;
                                          }),
                                      onTap: () {
                                        context
                                            .read<RadioButtonCubit>()
                                            .selectVehicle(index);
                                      },
                                      child: Row(
                                        children: [
                                          Radio<int>(
                                            fillColor:
                                                WidgetStateProperty.resolveWith<
                                                  Color
                                                >((states) {
                                                  return AppTheme.primaryColor;
                                                }),
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            value: index,
                                            activeColor: AppTheme.primaryColor,
                                          ),
                                          Text(
                                            status[index],
                                            style: TextStyle(
                                              color: AppTheme.black,
                                              fontSize: 15.sp,
                                              fontVariations: [
                                                FontVariation('wght', 600),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ),
                          );
                        },
                      ),
                      40.verticalSpace,
                      Row(
                        children: [
                          Expanded(
                            child: SubmitButton(
                              label: 'Cancel',
                              buttoncolor: AppTheme.cancelled,
                              buttonBorder: AppTheme.cancelled,
                              onpressed: () {
                                Get.back();
                              },
                            ),
                          ),
                          15.horizontalSpace,
                          Expanded(
                            child: SubmitButton(
                              label: 'Save',
                              onpressed: () {
                                final selectedStatus = context
                                    .read<RadioButtonCubit>()
                                    .state;
                                onSave(selectedStatus);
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
        ),
      ),
    );
  }
}
