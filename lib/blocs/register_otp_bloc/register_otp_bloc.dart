import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_config/flutter_config.dart';
import 'dart:io';

import '../../service/apiservice/apiservice.dart';
import '../../service/common/deviceInfo.dart';
import '../../service/common/firebase.dart';
import '../../service/common/time.dart';
import '../../service/commonservice/commonservice.dart';
import '../../service/tokenservice/tokenservice.dart';
part 'register_otp_event.dart';

part 'register_otp_state.dart';

class RegisterOtpBloc extends Bloc<RegisterOtpEvent, RegisterOtpState> {
  bool isValid = false;
  ApiService api = ApiService();
  DeviceInfo deviceInfo = DeviceInfo();
  bool isLoader = false;
  FireBase fireBase = FireBase();
  Time time = Time();
  TokenService tokenService = TokenService();
  var user;
  CommonService commonService = CommonService();

  RegisterOtpBloc() : super(OtpInitialState()) {
    on<OtpCheckEvent>(otpCheckEvent);
    on<OtpSubmitEvent>(otpSubmitEvent);
    // on<GetUserEvent>(getUserEvent);

  }

  FutureOr<void> otpCheckEvent(
      OtpCheckEvent event, Emitter<RegisterOtpState> emit) {
    if (event.otpValue.length == 4) {
      isValid = true;
    } else {
      isValid = false;
    }
    emit(OtpValidState());
  }


  FutureOr<void> otpSubmitEvent(
      OtpSubmitEvent event, Emitter<RegisterOtpState> emit) async {
    emit(OtpLoadingState());
    try {
      Map<String, dynamic> body = {
        "appUserSno": event.appUserSno,
        "otp": event.otp,
        "deviceId": await deviceInfo.getDeviceId()
      };

      print("bodyyyy $body");
      var result = await api.put("8010", "verify_otp", body);
      print("result ${result['data']}");
      if (result != null) {
        if (result['data'] != null) {
          bool isInValid = result['data']['isInValid'] ?? false;
          if (!isInValid) {
            commonService.presentToast('Verification Success.');
            emit(OtpSubmitState());
          } else {
            emit(ToastState("OTP is invalid"));
          }
        } else {
          emit(ToastState("Something went wrong, please try again"));
        }
      }
    } catch (e) {
      emit(ToastState('Something went wrong'));
    }
  }


  // Future<FutureOr<void>> getUserEvent(GetUserEvent event, Emitter<RegisterOtpState> emit) async {
  //   List<String> otp=[];
  //   for(int i=0;i<otp.length;i++){
  //     otp.add(otp[i]);
  //   }
  //   emit(GetUserState(otp));
  // }
}