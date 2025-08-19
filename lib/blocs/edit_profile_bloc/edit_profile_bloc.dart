import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/commonservice/commonservice.dart';
// import 'package:lms/service/photoService/photoservice.dart';
import 'package:lms/service/socketService/sockerService.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';
import '../../models/Fileupload/file_upload.dart';
import 'package:mime/mime.dart';

import '../../components/Profile/edit_profile.dart';

part 'edit_profile_event.dart';
part 'edit_profile_state.dart';

class EditProfileBloc extends Bloc<EditProfileEvent, EditProfileState> {
  final TokenService tokenService;
  final ApiService apiService;
  final CommonService commonService;
  // final MediaServices mediaService;
  final SocketService socketService;

  List<Map<String, dynamic>> currentMediaList = [];
  Map<String, dynamic>? profileInfo;


  EditProfileBloc({
    required this.tokenService,
    required this.apiService,
    required this.socketService,
    required this.commonService,
    // required this.mediaService,
  }) : super(EditProfileInitial()) {
    on<GetProfile>(_onGetProfile);
    on<UpdateProfile>(_onUpdateProfile);
    on<UploadPhotoEvent>(_onUpdateImage);
    on<GetImage>(getImage);
  }

  Future<void> _onGetProfile(GetProfile event, Emitter<EditProfileState> emit) async {
    try {
      emit(ProfileLoading());
      var user = await tokenService.getUser();
      Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
      var result = await apiService.get("8010", "get_profile", params);
      if (result != null && result['data'] != null) {
         profileInfo = result['data'][0];
        emit(ProfileLoaded(profileInfo: profileInfo!));
      } else {
        emit(ProfileError("Failed to load profile"));
      }
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }




  Future<void> _onUpdateImage(UploadPhotoEvent event, Emitter<EditProfileState> emit) async {
    try {
      List<FileUpload> resumeMedia = await socketService.send(files: event.file);
      emit(SetPhotoState(file: resumeMedia[0]));
      currentMediaList = [resumeMedia[0].toJson()];
      print('currentMediaList$currentMediaList');
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }


  Future<void> _onUpdateProfile(UpdateProfile event, Emitter<EditProfileState> emit) async {
    try {
      emit(ProfileLoading()); // Emit loading state

      var user = await tokenService.getUser();

      Map<String, dynamic> profileMediaObj = {
        "mediaSno": profileInfo!['media'] != null ? profileInfo!['media']['mediaSno'] : null,
        "containerName": "Profile",
        "deleteMediaList": [],
        "mediaList": currentMediaList,
      };

      Map<String, dynamic> body = {
        'profileSno': user['profileSno'],
        'appUserSno': user['appUserSno'],
        'firstName': event.firstName,
        'lastName': event.lastName,
        'mobile': event.mobile,
      };

      if(profileInfo!['media'] != null && currentMediaList.isNotEmpty){
        int mediaDetailSno = profileInfo!['media']['mediaDetailSno'];
        profileMediaObj['deleteMediaList'].add({'mediaDetailSno': mediaDetailSno});
        body['media'] = profileMediaObj;
      }

      if(profileInfo!['media'] != null && currentMediaList.isEmpty){
        body['media'] = profileInfo!['media'];
      }

      if(currentMediaList.isNotEmpty){
        body['media'] = profileMediaObj;
      }
      print("profile $body");
      var result = await apiService.put("8010", "update_profile_details", body);
      if (result != null) {
        user['firstName'] = event.firstName;
        user['lastName'] = event.lastName;
        tokenService.saveUser(user);
        commonService.presentToast('Profile updated successfully');
        emit(ProfileUpdated());
      } else {
        emit(ProfileError("Failed to update profile"));
      }
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }



  Future<XFile?> getImage(GetImage event, Emitter<EditProfileState> emit) async {
    XFile? pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 50);
    return pickedImage;
  }

  Stream<EditProfileState> mapEventToState(EditProfileEvent event) async* {
    if (event is UploadPhotoEvent) {
      yield ProfileLoading();
      try {
        List<FileUpload> resumeMedia = await socketService.send(
            files: event.file);
        yield ProfileUpdated();
      } catch (e) {
        yield ProfileError(e.toString());
      }
    }
  }

}
