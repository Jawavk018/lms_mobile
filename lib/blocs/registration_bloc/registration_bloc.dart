import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_config/flutter_config.dart';

import '../../components/Registration/otp_page.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/common/deviceInfo.dart';
import '../../service/commonservice/commonservice.dart';
import '../../service/tokenservice/tokenservice.dart';

// import '../../services/tokenservice/tokenservice.dart';

part 'registration_event.dart';

part 'registration_state.dart';

class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {

  int passwordValid = 0;
  bool isShow = false;
  bool isCheck = false;
  String isMobileNumber = '';
  ApiService api = ApiService();
  DeviceInfo deviceInfo = DeviceInfo();
  bool isLoader = false;
  CommonService commonService = CommonService();
  bool otp_visible = false;
  TokenService tokenService = TokenService();
  String firstname = '';

  RegistrationBloc() : super(RegistrationInitialState()) {
    on<UserIdTextChangeEvent>(registrationTextChangeEvent);
    on<ToggleCheckBoxChange>(toggleCheckBoxChange);
    on<RegistrationSubmitEvent>(registrationSubmitEvent);
  }

  FutureOr<void> registrationTextChangeEvent(
      UserIdTextChangeEvent event, Emitter<RegistrationState> emit) {
    RegExp mobileNumberCheck = RegExp(r'^(\+|00)?[0-9]+$');
    int i = 0;
    print(!mobileNumberCheck.hasMatch(event.isMobileNumber));

    if (event.isMobileNumber.isEmpty) {
      print(3);
      emit(UserIdInvalidState("Mobile Number is Required"));
    } else if (event.isMobileNumber.length < 10) {
      print(2);
      emit(UserIdInvalidState("Mobile Number should be 10 digits"));
    } else if (event.isMobileNumber.length == 10) {
      print(4);
      emit(ValidState());
    }
  }

  FutureOr<void> toggleCheckBoxChange(
      ToggleCheckBoxChange event, Emitter<RegistrationState> emit) {
    isCheck = !isCheck;
    print('object$isCheck');
    emit(CheckBoxChangeState());
  }

  Future<FutureOr<void>> registrationSubmitEvent(
      RegistrationSubmitEvent event, Emitter<RegistrationState> emit) async {
    isLoader = true;
    emit(LoadingState());
    try {
      Map<String, dynamic> body = {
        "firstName": event.firstName,
        "lastName": event.lastName,
        "userId": event.userId,
        "roleCdValue": event.roleCdValue,
        "isPrivacy": true,
        "deviceId": "12345",
      };
      print("roleCdValue $body");

      isLoader = false;
      var result = await api.post("8010", "verify_user", body);
      print("resultregister ${result['data']}");
      if (result['data'] != null) {
        if (result['data']['isAlready'] != null) {
          commonService.presentErrorToast("This Email id is already exists.");
        } else {
          commonService.presentToast("Your OTP is ${result['data']['otp']}");
          otp_visible = true;
          emit(RegistrationOtpNavState(appUserSno: result['data']['appUserSno'], otp: result['data']['otp']));
        }
      } else {
        emit(RegistrationSubmitErrorState(
            "Something went wrong please try again later"));
      }
    } catch (e) {
      emit(RegistrationSubmitErrorState('Something went wrong'));
    } finally {
      isLoader = false;
    }
  }

}
