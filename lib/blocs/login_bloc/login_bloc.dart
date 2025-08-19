import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_config/flutter_config.dart';

import '../../models/Login model/login_model.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/common/deviceInfo.dart';
import '../../service/common/firebase.dart';
import '../../service/common/time.dart';
import '../../service/tokenservice/tokenservice.dart';

part 'login_event.dart';

part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {

  int passwordValid = 0;
  bool isShow = false;
  bool isCheck = false;
  String isMobileNumber = '';
  ApiService api = ApiService();
  DeviceInfo deviceInfo = DeviceInfo();
  FireBase fireBase = FireBase();
  TokenService tokenService = TokenService();
  Time time = Time();
  bool isLoading = false;
  int i = 0;
  bool isMobile=false;
  bool isPass=false;

  LoginBloc() : super(LoginInitialState()) {
    on<UserIdTextChangeEvent>(loginTextChangeEvent);
    on<PasswordTextChangeEvent>(passwordTextChangeEvent);
    on<LoginSubmitEvent>(loginSubmitEvent);
    on<PasswordClearEvent>(passwordClearEvent);
    on<TogglePasswordVisibility>(togglePasswordVisibility);
    on<ToggleCheckBoxChange>(toggleCheckBoxChange);
  }

  FutureOr<void> loginTextChangeEvent(
      UserIdTextChangeEvent event, Emitter<LoginState> emit) {
    RegExp mobileNumberCheck = RegExp(r'^(\+|00)?[0-9]+$');
    print(!mobileNumberCheck.hasMatch(event.isMobileNumber));
    isMobile=false;
    if (event.isMobileNumber.isEmpty) {
      emit(UserIdInvalidState("Mobile Number is Required"));
    } else if (event.isMobileNumber.length < 10) {
      emit(UserIdInvalidState("Mobile number should be 10 digits"));
    } else if (event.isMobileNumber.length == 10) {
      isMobile=true;
      emit(LoginLoadCompletedState());
      if(isMobile&&isPass){
        emit(ValidState());
      }
    }
  }

  FutureOr<void> passwordTextChangeEvent(
      PasswordTextChangeEvent event, Emitter<LoginState> emit) {
    isPass=false;
    RegExp uppercaseCheck = RegExp(r'^(?=.*?[A-Z])');
    RegExp numberCheck = RegExp(r'[0-9]');
    RegExp specialCharacterCheck = RegExp(r'^(?=.*[!@#$&*])');
    if (event.passwordValue.isEmpty) {
      emit(PasswordInvalidState("Password is required"));
    } else {
      if (event.passwordValue.toString().length < 8) {
        // i++;
        emit(PasswordInvalidState("Password is required minimum 8 letters"));
      }else{
        isPass=true;
        emit(LoginLoadCompletedState());
        if(isMobile&&isPass){
          emit(ValidState());
        }
      }
    }
  }

  FutureOr<void> passwordClearEvent(
      PasswordClearEvent event, Emitter<LoginState> emit) {
    isMobileNumber.isEmpty;
    emit(PasswordClearState());
  }

  FutureOr<void> togglePasswordVisibility(
      TogglePasswordVisibility event, Emitter<LoginState> emit) {
    if (event.isShow) {
      emit(PasswordVisible());
    } else {
      emit(PasswordHidden());
    }
  }

  FutureOr<void> toggleCheckBoxChange(
      ToggleCheckBoxChange event, Emitter<LoginState> emit) {
    isCheck = !isCheck;
    print('object$isCheck');
    emit(CheckBoxChangeState());
  }

  FutureOr<void> loginSubmitEvent(
      LoginSubmitEvent event, Emitter<LoginState> emit) async {
    isLoading = true;
    emit(LoadingState());
    Map<String, dynamic> signInConfig = {
      "appSno": 1,
      "pushToken": await fireBase.getToken(),
      "deviceTypeCdValue": Platform.isAndroid ? "Android" : 'Ios',
      'deviceId': await deviceInfo.getDeviceId(),
      'loginOn': await time.getLocalTime(DateTime.now())
    };
    Map<String, dynamic> data = {
      "userId": event.userId,
      "password": event.password,
      "signInConfig": signInConfig
    };

    isLoading = false;
    var result = await api.post("8010", "login", data);
    if (result != null) {
      if (result['data'] != null) {
        LoginResultModel loginResult = LoginResultModel.fromJson(result['data']);
        var appUserRole = result['data']['selectedRole'];
        appUserRole = result['data']?['role']?[0]?['roleValue'];
        loginResult.roleValue = appUserRole;
        if (loginResult.isLoginSuccess) {
          var email = event.userId;
          var password = event.password;
          loginResult.userId = email;
          loginResult.password = password;
          await tokenService.saveUser(loginResult);
          emit(LoginSubmitState(true, 'Login Successfully'));
        } else {
          emit(LoginSubmitState(false, loginResult.msg ?? ''));
        }
      }else{
        emit(ErrorStates(result['msg']));
        emit(ValidState());
      }
    }
  }

}
