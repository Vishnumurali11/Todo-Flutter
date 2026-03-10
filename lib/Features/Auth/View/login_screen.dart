import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_todo_app/Common/Widgets/loading_button.dart';
import 'package:flutter_todo_app/Common/Widgets/primary_appbar.dart';
import 'package:flutter_todo_app/Common/Widgets/submit_button.dart';
import 'package:flutter_todo_app/Config/app_images.dart';
import 'package:flutter_todo_app/Config/app_theme.dart';
import 'package:flutter_todo_app/Core/Utils/ui_helper.dart';
import 'package:flutter_todo_app/Features/Auth/Bloc/Login/login_bloc.dart';
import 'package:flutter_todo_app/Features/Auth/Cubit/View%20Password/view_password_cubit.dart';
import 'package:flutter_todo_app/Features/Auth/View/sign_up_screen.dart';
import 'package:flutter_todo_app/Features/Home/View/home_screen.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final emailFocus = FocusNode();
  final passwordController = TextEditingController();
  final passwordFocus = FocusNode();
  bool readOnly = false;
  @override
  void initState() {
    super.initState();
    if (emailController.text.isEmpty) {
      emailFocus.requestFocus();
    }
  }

  void onLogin() {
    if (emailController.text.trim().isEmpty) {
      UiHelper.showToast('Please Enter Email');
      emailFocus.requestFocus();
      return;
    } else if (!UiHelper.isValidEmail(emailController.text.trim())) {
      UiHelper.showToast('Please Enter Valid Email Address');
      return;
    } else if (passwordController.text.trim().isEmpty) {
      UiHelper.showToast('Please enter password');
      passwordFocus.requestFocus();
      return;
    }
    context.read<LoginBloc>().add(
      RequestLoginEvent(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    emailFocus.dispose();
    passwordController.dispose();
    passwordFocus.dispose();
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
        child: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is LoginLoading) {
              readOnly = true;
            } else if (state is LoginSuccess) {
              readOnly = false;
              UiHelper.showToast(state.message);
              Get.offAll(() => HomeScreen());
            } else if (state is LoginError) {
              readOnly = false;
              UiHelper.showToast(state.error);
            }
          },
          builder: (context, state) {
            return Scaffold(
              appBar: PrimaryAppbar(title: 'Login', isleading: true),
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
                        controller: emailController,
                        focusNode: emailFocus,
                        readOnly: readOnly,
                        onTapOutside: UiHelper.tapout,
                        cursorColor: AppTheme.primaryColor,

                        style: TextStyle(
                          color: AppTheme.black,
                          fontVariations: [FontVariation('wght', 500)],
                          fontSize: 14.sp,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Enter Email Address',
                        ).applyDefaults(Theme.of(context).authTheme),
                      ),
                      20.verticalSpace,
                      BlocBuilder<ViewPasswordCubit, bool>(
                        builder: (context, showpassword) {
                          return TextField(
                            controller: passwordController,
                            focusNode: passwordFocus,
                            readOnly: readOnly,
                            onTapOutside: UiHelper.tapout,
                            obscureText: showpassword,
                            cursorColor: AppTheme.primaryColor,
                            style: TextStyle(
                              color: AppTheme.black,
                              fontVariations: [FontVariation('wght', 500)],
                              fontSize: 14.sp,
                            ),
                            decoration: InputDecoration(
                              labelText: 'Enter Password',
                              suffixIcon: TextButton(
                                onPressed: () {
                                  context
                                      .read<ViewPasswordCubit>()
                                      .togglePassword();
                                },
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: 5.w,
                                    right: 15.w,
                                  ),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Image.asset(
                                        AppImages.viewIcon,
                                        height: 22.h,
                                        width: 22.w,
                                      ),
                                      if (!showpassword)
                                        Transform.rotate(
                                          angle: -0.9,
                                          child: Container(
                                            width: 23.w,
                                            height: 2.h,
                                            color: AppTheme.black,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                              suffixIconConstraints: BoxConstraints(
                                maxHeight: 22.h,
                                maxWidth: 100.h,
                              ),
                            ).applyDefaults(Theme.of(context).authTheme),
                          );
                        },
                      ),
                      20.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              Get.to(() => SignUpScreen());
                            },
                            child: Text(
                              'Sign Up',
                              style: TextStyle(
                                color: AppTheme.primaryColor,
                                fontSize: 15.sp,
                                fontVariations: [FontVariation('wght', 400)],
                              ),
                            ),
                          ),
                        ],
                      ),
                      40.verticalSpace,
                      (state is LoginLoading)
                          ? const LoadingButton()
                          : SubmitButton(
                              label: 'Login',
                              onpressed: () {
                                onLogin();
                              },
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
