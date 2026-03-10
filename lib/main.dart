import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_todo_app/Config/app_theme.dart';
import 'package:flutter_todo_app/Features/Auth/Bloc/Login/login_bloc.dart';
import 'package:flutter_todo_app/Features/Auth/Bloc/Sign%20Up/sign_up_bloc.dart';
import 'package:flutter_todo_app/Features/Auth/Cubit/View%20Password/view_password_cubit.dart';
import 'package:flutter_todo_app/Features/Home/Cubit/Todo%20Lists/todo_lists_cubit.dart';
import 'package:flutter_todo_app/Features/Manage%20Users/Bloc/Add%20Or%20Edit%20User/add_edit_user_bloc.dart';
import 'package:flutter_todo_app/Features/Manage%20Users/Cubit/Radio%20Button/radio_button_cubit.dart';
import 'package:flutter_todo_app/Features/Splash/View/splash_screen.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart' as syspath;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await ScreenUtil.ensureScreenSize();
  final dir = await syspath.getApplicationDocumentsDirectory();
  Hive.init(dir.path);
  await Hive.openBox('LOCAL_STORAGE');
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => LoginBloc()),
            BlocProvider(create: (context) => ViewPasswordCubit()),
            BlocProvider(create: (context) => SignUpBloc()),
            BlocProvider(create: (context) => RadioButtonCubit()),
            BlocProvider(create: (context) => AddEditUserBloc()),
            BlocProvider(create: (context) => TodoListsCubit()),
          ],
          child: GetMaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.theme(),
            home: SplashScreen(),
          ),
        );
      },
    );
  }
}
