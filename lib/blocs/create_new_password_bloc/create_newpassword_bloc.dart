import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_config/flutter_config.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/tokenservice/tokenservice.dart';

part 'create_newpassword_event.dart';

part 'create_newpassword_state.dart';

class CreateNewPasswordBloc
    extends Bloc<CreateNewPasswordEvent, CreateNewPasswordState> {

  int passwordStrength = 0;
  int conPasswordStrength = 0;
  bool isShow = false;
  bool isView = false;
  bool isCheck = false;
  bool isValid = false;
  String isMobileNumber = '';
  TokenService tokenService = TokenService();
  ApiService apiService = ApiService();
  var user;
  CreateNewPasswordBloc()  : super(CreateNewPasswordInitialState()) {

    // on<LoginInitialEvent>(loginInitialEvent);
    // on<UserIdTextChangeEvent>(createNewPasswordTextChangeEvent);
    on<NewPasswordTextChangeEvent>(NewpasswordTextChangeEvent);
    on<ConPasswordTextChangeEvent>(conPasswordTextChangeEvent);
    on<CreateNewPasswordSubmitEvent>(createNewPasswordSubmitEvent);
    on<TogglePasswordVisibility>(togglePasswordVisibility);
    on<ToggleNewPasswordVisibility>(toggleNewPasswordVisibility);
    on<ToggleCheckBoxChange>(toggleCheckBoxChange);
  }

  FutureOr<void> NewpasswordTextChangeEvent(
      NewPasswordTextChangeEvent event, Emitter<CreateNewPasswordState> emit) {
    isValid = false;
    RegExp uppercaseCheck = RegExp(r'^(?=.*?[A-Z])');
    RegExp numberCheck = RegExp(r'[0-9]');
    RegExp specialCharacterCheck = RegExp(r'^(?=.*[!@#$&*])');
    int i = 0;
    if (uppercaseCheck.hasMatch(event.newPass.toString())) {
      print("uppercase_check");
      i++;
    }
    if (numberCheck.hasMatch(event.newPass.toString())) {
      print("number_check");
      i++;
    }
    if (specialCharacterCheck.hasMatch(event.newPass.toString())) {
      print("specialCharacterCheck");
      i++;
    }
    if (event.newPass.toString().length >= 8) {
      i++;
    }
    passwordStrength = i;
    emit(PasswordValidState());
  }

  FutureOr<void> conPasswordTextChangeEvent(
      ConPasswordTextChangeEvent event, Emitter<CreateNewPasswordState> emit) {
    isValid = false;
    RegExp uppercaseCheck = RegExp(r'^(?=.*?[A-Z])');
    RegExp numberCheck = RegExp(r'[0-9]');
    RegExp specialCharacterCheck = RegExp(r'^(?=.*[!@#$&*])');
    int i = 0;
    if (uppercaseCheck.hasMatch(event.conPass.toString())) {
      i++;
    }
    if (numberCheck.hasMatch(event.conPass.toString())) {
      i++;
    }
    if (specialCharacterCheck.hasMatch(event.conPass.toString())) {
      i++;
    }
    if (event.conPass.toString().length >= 8) {
      i++;
    }
    conPasswordStrength = i;
    emit(PasswordValidState());
  }

  FutureOr<void> toggleNewPasswordVisibility(
      ToggleNewPasswordVisibility event, Emitter<CreateNewPasswordState> emit) {
    isView = !isView;
    if (!event.isView) {
      emit(PasswordShow());
    } else {
      emit(PasswordHide());
    }
  }

  FutureOr<void> togglePasswordVisibility(
      TogglePasswordVisibility event, Emitter<CreateNewPasswordState> emit) {
    isShow = !isShow;
    if (!event.isShow) {
      emit(PasswordVisible());
    } else {
      emit(PasswordHidden());
    }
  }

  FutureOr<void> toggleCheckBoxChange(
      ToggleCheckBoxChange event, Emitter<CreateNewPasswordState> emit) {
    isCheck = !isCheck;
    emit(CheckBoxChangeState());
  }


  FutureOr<void> createNewPasswordSubmitEvent(
      CreateNewPasswordSubmitEvent event,
      Emitter<CreateNewPasswordState> emit) async {
    try {
      user = await tokenService.getUser();
      Map<String, dynamic> body = {
        "appUserSno": event.appUserSno,
        "password": event.password2
      };
      print(user);
      emit(CreateNewPasswordLoadingState());
      var result = await apiService.put("8010", "set_user_password", body);
      if (result != null) {
        emit(CreateNewPasswordLoadedState());
      } else {
        emit(CreateNewPasswordErrorState("Could not fetch"));
      }
    } catch (e) {
      emit(CreateNewPasswordErrorState('Something went wrong'));
    }
  }

}
