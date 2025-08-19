import 'dart:convert';

LoginResultModel loginResultModelFromJson(String str) =>
    LoginResultModel.fromJson(json.decode(str));

String loginResultModelToJson(LoginResultModel data) =>
    json.encode(data.toJson());

class LoginResultModel {
  bool isLoginSuccess;
  int? appUserSno;
  int? roleCd;
  String? roleValue;
  int? signinConfigSno;
  int? appUserRoleSno;
  int? profileSno;

  String? msg = '';
  String? firstName = '';
  String? lastName = '';
  String? userId = '';
  String? password = '';
  LoginResultModel(
      {required this.isLoginSuccess,
      required this.appUserSno,
      required this.roleCd,
      required this.roleValue,
      required this.signinConfigSno,
      required this.msg,
      required this.appUserRoleSno,
      required this.profileSno,
      required this.firstName,
      required this.lastName,
      required this.userId,
      required this.password});

  factory LoginResultModel.fromJson(Map<String, dynamic> json) =>
      LoginResultModel(
          isLoginSuccess: json["isLoginSuccess"],
          appUserSno: json["appUserSno"],
          roleCd: json["roleCd"],
          roleValue: json["roleValue"],
          signinConfigSno: json["signinConfigSno"],
          msg: json["msg"] ?? '',
          appUserRoleSno: json['appUserRoleSno'],
          profileSno: json['profileSno'],
          firstName: json['firstName'],
          lastName: json['lastName'],
          userId: json['userId'],
          password: json['password']);
  Map<String, dynamic> toJson() => {
        "isLoginSuccess": isLoginSuccess,
        "appUserSno": appUserSno,
        "roleCd": roleCd,
        "roleValue": roleValue,
        "signinConfigSno": signinConfigSno,
        "msg": msg,
        'appUserRoleSno': appUserRoleSno,
        "profileSno": profileSno,
        'userId': userId,
        'password': password
      };
}
