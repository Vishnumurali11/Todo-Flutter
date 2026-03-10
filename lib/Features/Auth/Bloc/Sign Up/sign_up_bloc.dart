import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todo_app/Common/Model/user_data.dart';
import 'package:flutter_todo_app/Core/Utils/hive_helper.dart';
import 'package:flutter_todo_app/Core/Utils/network_helper.dart';
import 'package:flutter_todo_app/Core/Utils/ui_helper.dart';
import 'package:http/http.dart';
part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final FirebaseAuth auth = FirebaseAuth.instance;
  SignUpBloc() : super(SignUpInitial()) {
    on<SignUpEvent>((event, emit) {});
    on<RequestSignUpEvent>((event, emit) async {
      final noNetwork = await NetworkHelper.isNotConnected();
      if (noNetwork) {
        emit(SignUpError(error: 'No Network'));
      } else {
        try {
          emit(SignUpLoading());

          final userCredential = await auth.createUserWithEmailAndPassword(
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
            emit(SignUpSuccess(message: "Account created successfully"));
          } else {
            emit(SignUpError(error: "Signup failed"));
          }
        } on FirebaseAuthException catch (e) {
          if (e.code == 'email-already-in-use') {
            emit(SignUpError(error: "Email already registered"));
          } else if (e.code == 'weak-password') {
            emit(SignUpError(error: "Password must be at least 6 characters"));
          } else if (e.code == 'invalid-email') {
            emit(SignUpError(error: "Invalid email address"));
          } else {
            emit(SignUpError(error: e.message ?? "Signup error"));
          }
        } on ClientException {
          emit(SignUpError(error: 'Network Connection Interrupted'));
        } on SocketException {
          emit(SignUpError(error: ('Network Connection Interrupted')));
        } catch (e) {
          if (!isClosed) {
            emit(
              SignUpError(error: UiHelper.getMsgFromException(e.toString())),
            );
          }
        }
      }
    });
  }
}
