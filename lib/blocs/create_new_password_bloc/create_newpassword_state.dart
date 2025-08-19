part of 'create_newpassword_bloc.dart';


@immutable
abstract class CreateNewPasswordState{}

class CreateNewPasswordInitialState extends CreateNewPasswordState{}

class NewPasswordInvalidState extends CreateNewPasswordState{
  final String errorMsgOne;
  NewPasswordInvalidState(this.errorMsgOne);
}

class PasswordInvalidState extends CreateNewPasswordState{
  final String errorMsg;
  PasswordInvalidState(this.errorMsg);
}

class ValidState extends CreateNewPasswordState{}

class PasswordHidden extends CreateNewPasswordState {}

class PasswordVisible extends CreateNewPasswordState {}

class PasswordShow extends CreateNewPasswordState {}

class PasswordHide extends CreateNewPasswordState {}

class CheckBoxChangeState extends CreateNewPasswordState{}

class CreateNewPasswordSubmitState extends CreateNewPasswordState{}


class PasswordValidState extends CreateNewPasswordState{}

class PasswordErrorState extends CreateNewPasswordState{
  String errorMsg;
  PasswordErrorState(this.errorMsg);
}

class NewPasswordValidState extends CreateNewPasswordState{}

class CreateNewPasswordLoadingState extends CreateNewPasswordState{}

class CreateNewPasswordLoadedState extends CreateNewPasswordState{}

class CreateNewPasswordErrorState extends CreateNewPasswordState{
  final String msg;
  CreateNewPasswordErrorState(this.msg);
}