part of 'edit_profile_bloc.dart';

abstract class EditProfileState {}

class EditProfileInitial extends EditProfileState {}

class ProfileLoading extends EditProfileState {}

class ProfileLoaded extends EditProfileState {
  final Map<String, dynamic> profileInfo;

  ProfileLoaded({required this.profileInfo});
}

class ProfileUpdated extends EditProfileState {}

class ProfileError extends EditProfileState {
  final String message;

  ProfileError(this.message);
}


class ImageUpdated extends EditProfileState {
  // final String? imagePath;
  // ImageUpdated({this.imagePath});
}

class SetPhotoState extends EditProfileState {
  FileUpload file;
  // String msg;
  SetPhotoState({required this.file});
}

class ImageError extends EditProfileState {
  final String message;

  ImageError(this.message);
}

class ValuesSet extends EditProfileState {
  final Map<String, dynamic> values;

  ValuesSet({required this.values});
}
