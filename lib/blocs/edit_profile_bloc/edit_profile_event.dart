part of 'edit_profile_bloc.dart';

abstract class EditProfileEvent {}

class GetProfile extends EditProfileEvent {}

class GetImage extends EditProfileEvent {}

class UpdateProfile extends EditProfileEvent {
  final String firstName;
  final String lastName;
  final String mobile;
  final List<Map<String, dynamic>> media;
  final ImagePicker picker = ImagePicker();

  UpdateProfile({required this.firstName, required this.lastName, required this.mobile, required this.media});
}

class UpdateImage extends EditProfileEvent {
  // final String mediaType;
  // UpdateImage({required this.mediaType});
}

class UploadPhotoEvent extends EditProfileEvent {
  final List<File> file;
  UploadPhotoEvent({required this.file});
}

class SetValues extends EditProfileEvent {
  final String key;
  final dynamic value;

  SetValues({required this.key, required this.value});
}


