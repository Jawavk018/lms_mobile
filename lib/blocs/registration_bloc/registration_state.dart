part of 'registration_bloc.dart';


@immutable
abstract class RegistrationState{}
abstract class RegistrationActionState extends RegistrationState{}

class RegistrationInitialState extends RegistrationState{}

class RegistrationLoadCompletedState extends RegistrationState{}

class UserIdInvalidState extends RegistrationState{
  final String errorMsg;
  UserIdInvalidState(this.errorMsg);
}

class PasswordInvalidState extends RegistrationState{
  final String errorMsg;
  PasswordInvalidState(this.errorMsg);
}


class ToastState extends RegistrationState{
  final String errorMsg;
  ToastState(this.errorMsg);
}
class UserIdValidState extends RegistrationState{
  UserIdValidState(String s);
}

class PasswordValidState extends RegistrationState{}

class ValidState extends RegistrationState{}

class RegistrationLoadingState extends RegistrationState{}

class ZeroMatchState extends RegistrationState{}

class OneMatchState extends RegistrationState{}

class TwoMatchState extends RegistrationState{}

class ThreeMatchState extends RegistrationState{}

class FourMatchState extends RegistrationState{}

class PasswordClearState extends RegistrationState{}

class PasswordHidden extends RegistrationState {}

class PasswordVisible extends RegistrationState {}

class NavChangePasswordState extends RegistrationState {}

class ConsigneeHomeState extends RegistrationState {}

class HomeState extends RegistrationState {}

class CheckBoxChangeState extends RegistrationState{}

class RegistrationOtpNavState extends RegistrationActionState{
   int appUserSno;
   String otp;
   RegistrationOtpNavState({required this.appUserSno,required this.otp});
}

class RegistrationSubmitErrorState extends RegistrationActionState{
  String msg;
  RegistrationSubmitErrorState(this.msg);
}

class RegistrationPassNavState extends RegistrationActionState{}

class RegistrationProfileNavState extends RegistrationActionState{}
class LoadingState extends RegistrationState{}

