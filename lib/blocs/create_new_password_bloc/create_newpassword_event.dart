part of 'create_newpassword_bloc.dart';


@immutable
abstract class CreateNewPasswordEvent{}

class CreateNewPasswordInitialEvent extends CreateNewPasswordEvent{}

class ConPasswordTextChangeEvent extends CreateNewPasswordEvent{
  final newPass;
  final conPass;
  ConPasswordTextChangeEvent(this.newPass,this.conPass);
}

class NewPasswordTextChangeEvent extends CreateNewPasswordEvent{
  final newPass;
  // final String passwordValues;
  // final String isMobileNumber;
  NewPasswordTextChangeEvent(this.newPass);
}

class CreateNewPasswordSubmitEvent extends CreateNewPasswordEvent{
  int appUserSno;
  final String password1;
  final String password2;
  CreateNewPasswordSubmitEvent(this.appUserSno,this.password1, this.password2);
}

class TogglePasswordVisibility extends CreateNewPasswordEvent {
  final bool isShow;
  TogglePasswordVisibility(this.isShow);
}

class ToggleNewPasswordVisibility extends CreateNewPasswordEvent {
  final bool isView;
  ToggleNewPasswordVisibility(this.isView);
}

class ToggleCheckBoxChange extends CreateNewPasswordEvent{
  final bool isCheck;
  ToggleCheckBoxChange(this.isCheck);
}

