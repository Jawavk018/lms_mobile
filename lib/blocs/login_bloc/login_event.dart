part of 'login_bloc.dart';


@immutable
abstract class LoginEvent{}

class LoginInitialEvent extends LoginEvent{}

class UserIdTextChangeEvent extends LoginEvent{
  final String isMobileNumber;
  UserIdTextChangeEvent(this.isMobileNumber);
}
class PasswordTextChangeEvent extends LoginEvent{
  final String passwordValue;
  final String isMobileNumber;
  PasswordTextChangeEvent(this.isMobileNumber,this.passwordValue);
}

class LoginSubmitEvent extends LoginEvent{
  final String userId;
  final String password;
  LoginSubmitEvent(this.userId,this.password);
}

class PasswordClearEvent extends LoginEvent{}

class TogglePasswordVisibility extends LoginEvent {
  final bool isShow;
  TogglePasswordVisibility(this.isShow);
}

class ToggleCheckBoxChange extends LoginEvent{
  final bool isCheck;
  ToggleCheckBoxChange(this.isCheck);
}


class NavChangePasswordEvent extends LoginEvent{}
