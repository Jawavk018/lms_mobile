part of 'register_otp_bloc.dart';


@immutable
abstract class RegisterOtpState{}

abstract class RegisterOtpActionState extends RegisterOtpState{}

class OtpInitialState extends RegisterOtpState{}

class GetUserState extends RegisterOtpState{
  List<String> otp=[];
  GetUserState(this.otp);
}

class OtpValidState extends RegisterOtpState{}
class ToastState extends RegisterOtpActionState{
  final String errorMsg;
  ToastState(this.errorMsg);
}

class OtpSubmitState extends RegisterOtpState{
  // int appUserSno;
  // String otp;
  // OtpSubmitState({required this.appUserSno,required this.otp});
}

class OtpLoadingState extends RegisterOtpState{}
