part of 'login_bloc.dart';


@immutable
abstract class LoginState{}

class LoginInitialState extends LoginState{}

class LoginLoadCompletedState extends LoginState{}

class UserIdInvalidState extends LoginState{
  final String errorMsg;
  UserIdInvalidState(this.errorMsg);
}

class PasswordInvalidState extends LoginState{
  final String errorMsg;
  PasswordInvalidState(this.errorMsg);
}


class ToastState extends LoginState{
  final String errorMsg;
  ToastState(this.errorMsg);
}
class UserIdValidState extends LoginState{
  UserIdValidState(String s);
}

class PasswordValidState extends LoginState{}

class ValidState extends LoginState{}

class LoginLoadingState extends LoginState{}

class ZeroMatchState extends LoginState{}

class OneMatchState extends LoginState{}

class TwoMatchState extends LoginState{}

class ThreeMatchState extends LoginState{}

class FourMatchState extends LoginState{}

class PasswordClearState extends LoginState{}

class PasswordHidden extends LoginState {}

class PasswordVisible extends LoginState {}

class NavChangePasswordState extends LoginState {}

class ConsigneeHomeState extends LoginState {}

class HomeState extends LoginState {}

class CheckBoxChangeState extends LoginState{}

class LoginSubmitState extends LoginState{
  final String msg;
  final bool loginStatus;
  LoginSubmitState(this.loginStatus, this.msg);
}
class LoadingState extends LoginState{}

class EditProfileNavState extends LoginState{}

class ErrorStates extends LoginState{
  final String msg;
  ErrorStates(this.msg);
}