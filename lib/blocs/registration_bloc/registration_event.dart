part of 'registration_bloc.dart';


@immutable
abstract class RegistrationEvent{}

class RegistrationInitialEvent extends RegistrationEvent{}

class UserIdTextChangeEvent extends RegistrationEvent{
  final String isMobileNumber;
  UserIdTextChangeEvent(this.isMobileNumber);
}
class PasswordTextChangeEvent extends RegistrationEvent{
  final String passwordValue;
  final String isMobileNumber;
  PasswordTextChangeEvent(this.isMobileNumber,this.passwordValue);
}



class RegistrationSubmitEvent extends RegistrationEvent{
  final String firstName;
  final String lastName;
  final String userId;
  final String roleCdValue;
  RegistrationSubmitEvent(this.firstName,this.lastName,this.userId,this.roleCdValue);
}

class PasswordClearEvent extends RegistrationEvent{}

class TogglePasswordVisibility extends RegistrationEvent {
  final bool isShow;
  TogglePasswordVisibility(this.isShow);
}

class ToggleCheckBoxChange extends RegistrationEvent{
  final bool isCheck;
  ToggleCheckBoxChange(this.isCheck);
}

class NavChangePasswordEvent extends RegistrationEvent{}
