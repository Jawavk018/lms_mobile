import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms/blocs/edit_profile_bloc/edit_profile_bloc.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/apiservice/apiservice.dart';
import 'package:lms/service/common/filepicker.dart';
import 'package:lms/service/commonservice/commonservice.dart';
import 'package:lms/service/socketService/sockerService.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';
import 'package:lms/components/common/gradient_button_color.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditProfileBloc(
        tokenService: TokenService(),
        apiService: ApiService(),
        commonService: CommonService(),
        // mediaService: MediaServices(),
        socketService: SocketService(),
      )..add(GetProfile()),
      child: EditProfileView(),
    );
  }
}

class EditProfileView extends StatefulWidget {
  @override
  _EditProfileViewState createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final TextEditingController _firstName = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _mobileNumber = TextEditingController();
  String? _imagePath;
  List media = [];
  XFile? imageFile;
  FileManager fileManager = FileManager();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.white),
        backgroundColor: AppColors.black,
        title: const Align(
          alignment: Alignment.topLeft,
          child: AppText(
            text: "Edit Profile",
            fontSize: 18,
            color: AppColors.white,
          ),
        ),
      ),
      body: BlocConsumer<EditProfileBloc, EditProfileState>(
        listener: (context, state) {
          if (state is ProfileLoaded) {
            _firstName.text = state.profileInfo['firstName'];
            _lastName.text = state.profileInfo['lastName'];
            _mobileNumber.text = state.profileInfo['mobile'] ?? '';
            _imagePath = state.profileInfo['media']['mediaUrl'] ?? '';
          } else if (state is ProfileUpdated) {
            Navigator.pop(context, true);
          } else if (state is SetPhotoState) {
            setState(() {
              _imagePath = state.file.mediaUrl;
            });
          }
        },
        builder: (context, state) {
          String imageUrl =
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrHu2W_cj-YHz2V48nnFRAWM__S4wc369qH7HzrmnDgB_6-KV7xSb9UoR5zrOQMGMoAr8&usqp=CAU";
          if (state is ProfileUpdated) {
            // imageUrl = state.profileImage.mediaUrl!; // Accessing the 'mediaUrl' field
          }
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: ListView(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 180,
                      height: 180,
                      padding: const EdgeInsets.all(10),
                      child: Stack(
                        children: [
                          Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.ashGrey,width: 5),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: Image.network(
                                width: 140,
                                height: 140,
                                fit: BoxFit.cover,
                                _imagePath ?? imageUrl,
                              ),
                            ),
                          ),
                          Positioned(
                              bottom: 10,
                              left: 55,
                              child: Image.asset("assets/images/png/change-profile.png"))
                        ],
                      ),
                    ),

                    GestureDetector(
                      onTap: () async {
                        FilePickerResult? result =
                        await FilePicker.platform.pickFiles(
                          type: FileType.custom,
                          allowedExtensions: ['jpg', 'jpeg'],
                          allowMultiple: false,
                        );
                        if (result != null) {
                          List<File> files =
                          result.paths.map((path) => File(path!)).toList();
                          context
                              .read<EditProfileBloc>()
                              .add(UploadPhotoEvent(file: files));
                        }
                      },
                      child: const AppText(
                        textAlign: TextAlign.center,
                        text: "Change profile image",
                        fontSize: 12,
                        fontStyle: TextStyle(
                          decorationColor: AppColors.grey,
                          decoration: TextDecoration.underline,
                          color: AppColors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 18,
                ),
                const AppText(
                  text: 'Personal information',
                  fontSize: 14,
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(
                  height: 10,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: TextField(
                    style: const TextStyle(color: Colors.white),
                    controller: _firstName,
                    keyboardType: TextInputType.text,
                    decoration:  InputDecoration(
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Image.asset(
                          "assets/images/png/name.png",
                          color: AppColors.white, // Set icon color if needed
                        ),
                      ),
                      hintText: 'First name',
                      hintStyle: TextStyle(color: AppColors.grey),
                      fillColor: AppColors.ashGrey,
                      filled: true,
                      border: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.white),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: TextField(
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.text,
                    controller: _lastName,
                    decoration:  InputDecoration(
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Image.asset(
                          "assets/images/png/name.png",
                          color: AppColors.white, // Set icon color if needed
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.white),
                      ),
                      hintText: 'Last name',
                      hintStyle: TextStyle(color: AppColors.grey),
                      fillColor: AppColors.ashGrey,
                      filled: true,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: TextField(
                    style: const TextStyle(color: Colors.white),
                    maxLength: 10,
                    controller: _mobileNumber,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Image.asset(
                          "assets/images/png/phone.png",
                          color: AppColors.white, // Set icon color if needed
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.transparent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.white),
                      ),
                      hintText: 'Mobile number',
                      hintStyle: TextStyle(color: AppColors.grey),
                      fillColor: AppColors.ashGrey,
                      filled: true,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    gradient: AppGradients.commonGradient,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: BlocBuilder<EditProfileBloc, EditProfileState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        onPressed: state is! ProfileLoading
                            ? () {
                                var firstName = _firstName.text;
                                var lastName = _lastName.text;
                                var mobile = _mobileNumber.text;
                                List<Map<String, dynamic>> typedMedia = media
                                    .map((item) => item as Map<String, dynamic>)
                                    .toList();
                                context
                                    .read<EditProfileBloc>()
                                    .add(UpdateProfile(
                                      firstName: firstName,
                                      lastName: lastName,
                                      mobile: mobile,
                                      media: typedMedia,
                                    ));
                              }
                            : null, // Disable button if loading
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: state is ProfileLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                    color: Colors.white),
                              )
                            : const AppText(
                                text: 'Update',
                                color: Colors.white,
                                fontSize: 14,
                              ),
                      );
                    },
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
