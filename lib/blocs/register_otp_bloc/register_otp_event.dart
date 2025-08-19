
part of 'register_otp_bloc.dart';

@immutable
abstract class RegisterOtpEvent{}

class OtpInitialEvent extends RegisterOtpEvent{}

class OtpSubmitEvent extends RegisterOtpEvent{
 int appUserSno;
 String otp;
  OtpSubmitEvent( {required this.appUserSno,required this.otp});
}

class OtpCheckEvent extends RegisterOtpEvent{
  final String otpValue;
  OtpCheckEvent(this.otpValue);
}

class GetUserEvent extends RegisterOtpEvent{}