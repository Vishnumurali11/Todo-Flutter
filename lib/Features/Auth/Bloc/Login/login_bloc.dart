import 'dart:io';
import 'package:flutter_todo_app/Common/Model/user_data.dart';
import 'package:flutter_todo_app/Core/Utils/hive_helper.dart';
import 'package:flutter_todo_app/Core/Utils/ui_helper.dart';
import 'package:http/http.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todo_app/Core/Utils/network_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final FirebaseAuth auth = FirebaseAuth.instance;
  LoginBloc() : super(LoginInitial()) {
    on<LoginEvent>((event, emit) {});
    on<RequestLoginEvent>((event, emit) async {
      final noNetwork = await NetworkHelper.isNotConnected();
      if (noNetwork) {
        emit(LoginError(error: 'No Network'));
      } else {
        try {
          emit(LoginLoading());

          final userCredential = await auth.signInWithEmailAndPassword(
            email: event.email,
            password: event.password,
          );

          if (userCredential.user != null) {
            await HiveHelper.writeBool('isLoggedIn', true);

            final userData = UserData(
              id: userCredential.user?.uid,
              email: userCredential.user?.email,
              name: userCredential.user?.displayName ?? '',
            );
            await HiveHelper.write('uid', userCredential.user?.uid);
            await HiveHelper.saveUserDetail(userData);
            emit(LoginSuccess(message: "Login Successful"));
          } else {
            emit(LoginError(error: "Login Failed"));
          }
        } on FirebaseAuthException catch (e) {
          if (e.code == 'user Not-found') {
            emit(LoginError(error: "User not found"));
          } else if (e.code == 'wrong-password') {
            emit(LoginError(error: "Wrong password"));
          } else if (e.code == 'invalid-email') {
            emit(LoginError(error: "Invalid email"));
          } else {
            emit(LoginError(error: e.message ?? "Login error"));
          }
        } on ClientException {
          emit(LoginError(error: 'Network Connection Interrupted'));
        } on SocketException {
          emit(LoginError(error: ('Network Connection Interrupted')));
        } catch (e) {
          if (!isClosed) {
            emit(LoginError(error: UiHelper.getMsgFromException(e.toString())));
          }
        }
      }
    });
  }
}
