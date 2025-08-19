import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/ChatWithTutor/chat_to_tutor.dart';
import 'package:lms/components/Custom%20Bottom%20Dialog/bottom_dialog.dart';
import 'package:lms/components/Ongoing_courses/ongoing_courses.dart';
import 'package:lms/components/Profile/wallet.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../components/common/app_text.dart';
import '../../components/common/custom_dialog.dart';
import '../../cores/cores.dart';
import '../../routes/app_router.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/commonservice/commonservice.dart';
import '../../service/tokenservice/tokenservice.dart';
import '../Favourites/favourites_likes.dart';
import '../Home/leaderboard.dart';
import '../Profile/certificates.dart';
import '../Profile/edit_profile.dart';
import '../Profile/payment.dart';
import '../Splash screen/login.dart';
import '../common/gradient_button_color.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});
  static const String routeName = '/profile';

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  TokenService tokenService = TokenService();
  ApiService apiService = ApiService();
  Map<String, dynamic> profileInfo = {};
  CommonService commonService = CommonService();
  var user;
  List menu = [
    {'title': 'Certifications', 'icon': Icons.arrow_forward_ios_rounded},
    {'title': 'Ongoing courses', 'icon': Icons.arrow_forward_ios_rounded},
    {'title': 'Favourites', 'icon': Icons.arrow_forward_ios_rounded},
    {'title': 'Wallet', 'icon': Icons.arrow_forward_ios_rounded},
    {'title': 'Leaderboard', 'icon': Icons.arrow_forward_ios_rounded},
    {'title': 'Course Purchase History', 'icon': Icons.arrow_forward_ios_rounded},
    {'title': 'Chat', 'icon': Icons.arrow_forward_ios_rounded},
    {'title': 'Logout', 'icon': Icons.logout}
  ];
  // State variables for password visibility
  bool _isCurrentPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading =true;

  // late FormGroup passwordForm;

  final FormGroup passwordForm = FormGroup({
    'currentPassword': FormControl<String>(validators: [Validators.required]),
    'newPassword': FormControl<String>(
      validators: [
        Validators.required,
        Validators.minLength(6),
        Validators.maxLength(15),
      ],
    ),
    'confirmPassword': FormControl<String>(
      validators: [Validators.required],
    ),
  }, validators: [
    Validators.mustMatch('newPassword', 'confirmPassword')
  ]);

  @override
  void initState() {
    super.initState();
    passwordForm.control('currentPassword').valueChanges.listen((value) async {
      final user = await tokenService.getUser();
      final currentPassword = user['password'];

      if (value != currentPassword) {
        passwordForm.control('currentPassword').setErrors({'mismatch': true});
      } else {
        passwordForm.control('currentPassword').removeError('mismatch');
      }
    });
    getProfile();
  }

  @override
  void dispose() {
    passwordForm.dispose(); // Dispose of the TabController
    super.dispose();
  }

  Map<String, dynamic>? passwordMatchValidator(FormGroup formGroup) {
    final password = formGroup.control('password').value;
    final confirmPassword = formGroup.control('confirmPassword').value;
    if (password != confirmPassword) {
      return {'passwordMismatch': 'Passwords do not match'};
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(
          color: AppColors.white, //change your color here
        ),
        // leading: Icon(Icons.shopping_cart),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppText(
              text: 'Account',
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            )
          ],
        ),
      ),
      body: Center(child: _buildCard(context)),
    );
  }

  Widget _buildCard(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          children: [
            SizedBox(
              width: 380,
              child: Card(
                color: Colors
                    .transparent, // Set the background color to transparent
                elevation: 0, // Remove shadow for a cleaner look
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    color: AppColors.grey.withOpacity(0.3),
                  ), // Set the border color and width
                  borderRadius:
                      BorderRadius.circular(12), // Set border radius if needed
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.all(16.0), // Add padding inside the card
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _isLoading
                          ? const Center(
                        child: CircularProgressIndicator(
                          backgroundColor: Colors.white,
                          color: AppColors.purple,
                          strokeWidth: 2.0,
                        ),
                      ):  Container(
                        width: 180,
                        height: 180,
                        padding: EdgeInsets.all(10),
                        child:Stack(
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
                                    '${profileInfo['media']?['mediaUrl'] ?? "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSrHu2W_cj-YHz2V48nnFRAWM__S4wc369qH7HzrmnDgB_6-KV7xSb9UoR5zrOQMGMoAr8&usqp=CAU"}',
                                  ),
                                ),
                            ),
                            Positioned(
                              bottom: 10,
                                left: 55,
                                child: GestureDetector(
                                  onTap: () async{
                                    var result = await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const EditProfile(),
                                      ),
                                    );
                                    if (result != null) {
                                      getProfile();
                                    }
                                  },
                                    child: Image.asset("assets/images/png/edit.png")))
                          ],
                        ),
                      ),
                      AppText(
                        text:
                            "${profileInfo['firstName'] ?? ''} ${profileInfo['lastName'] ?? ''}",
                        fontSize: 14,
                        color: AppColors.white,
                      ),
                      AppText(
                        text: user != null ? '${user['userId']}' : '',
                        fontSize: 12,
                        color: AppColors.grey,
                      ),
                      const SizedBox(height: 10),
                      InkWell(
                        onTap: () => _showChangePasswordBottomSheet(context),
                        child: const AppText(
                          text: "Change password",
                          fontSize: 14,
                          fontStyle: TextStyle(
                            color: Color(0xFF28C7E9),
                            decoration: TextDecoration.underline,
                            decorationColor: Color(0xFF28C7E9),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 12,
            ),
        Container(
          // Adjust height as needed
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.grey.withOpacity(0.3),
              width: 1,
            ), // Grey border color
          ),
          child: Card(
            color: Colors.transparent, // Make Card background transparent
            elevation: 0, // Remove Card shadow
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(
                            "assets/images/png/premium.png", // Replace with your image URL
                            width: 80,
                            height: 80,
                          ),
                          // Text with inline content
                          const Column(
                            children: [
                              AppText(text: "Premium Member", fontSize: 16,  fontWeight: FontWeight.bold,color: AppColors.grey,),
                              AppText(text: "End on 29th July 2024", fontSize: 14,  fontWeight: FontWeight.normal,color: AppColors.grey,)
                            ],
                          ),
                        ],
                      ),
                      // Leading image

                      TextButton(
                        onPressed: () {
                        },
                        style: TextButton.styleFrom(
                          textStyle: const TextStyle(
                            fontSize: 14,
                            color: AppColors.yellow,
                          ),
                        ),
                        child: const AppText(
                          text: 'Upgrade now',
                          fontSize: 12,
                          color: AppColors.yellow,
                          fontStyle: TextStyle(
                            color: Color(0xFFE9BC28),
                            decoration: TextDecoration.underline,
                            decorationColor: Color(0xFFE9DF28),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),

              ],
            ),
          ),
        ),

        const SizedBox(
              height: 12,
            ),
            Container(
              width: 380,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [
                    AppColors.purple.withOpacity(0.9),
                    Colors.transparent
                  ],
                  stops: [0.6, 1.0],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.purple.withOpacity(0),
                    spreadRadius: 5,
                    blurRadius: 20,
                    offset: Offset(8, 0), // Position the shadow to the right
                  ),
                ],
              ),
              child: Card(
                color: Colors.transparent, // Make Card background transparent
                elevation: 0, // Remove the Card shadow
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    "Learnhub",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Text color
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 12,
            ),

            Column(
              children: [
                for (int i = 0; i < menu.length; i++) ...[
                  InkWell(
                    onTap: () async {
                      if (menu[i]['title'] == 'Logout') {
                        _showLogoutBottomSheet(context);
                      } else if (menu[i]['title'] == 'Favourites') {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FavouritesAndLikesPage(),
                            ));
                      } else if (menu[i]['title'] == 'Course Purchase History') {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Payment(),
                            ));
                      } else if (menu[i]['title'] == 'Certifications') {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => YourCertificates(),
                            ));
                      }else if (menu[i]['title'] == 'Wallet') {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Wallet(selectedAmount: '',),
                            ));
                      }
                      else if (menu[i]['title'] == 'Leaderboard') {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  LeaderBoard(),
                            ));
                      }
                      else if (menu[i]['title'] == 'Ongoing courses') {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  OngoingCourses(),
                            ));
                      }
                      else if (menu[i]['title'] == 'Chat') {
                        Map<String, dynamic> data = {
                          "tutorDetail": profileInfo
                        };
                        var result = await GoRouter.of(context).push(
                          ChatToTutor.routeName,
                          extra: data,
                        );
                        print("tutorDetail$result");
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //       builder: (context) =>
                        //            ChatToTutor(course: null),
                        //     ));
                      }
                      else {
                        print('logout');
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text: menu[i]['title'],
                            fontSize: 14,
                            color: AppColors.white,
                            fontWeight: FontWeight.normal,
                          ),
                          Icon(
                            menu[i]['icon'],
                            color: AppColors.grey,
                            size: menu[i]['title'] == 'Logout' ? 20 : 14,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (i < menu.length - 1)
                     Divider(
                      height: 1,
                      color: AppColors.grey.withOpacity(0.1),
                    ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showLogoutBottomSheet(BuildContext context) async {
    final ScrollController scrollController = ScrollController();
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.black,
      elevation: 100,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return SingleChildScrollView(
              controller: scrollController,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom,
                      left: 20,
                      right: 20,
                      top: 20,
                    ),
                    child: ReactiveForm(
                      formGroup: passwordForm,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 40),
                          const Center(
                            child: Column(
                              children: [
                                AppText(
                                  text: 'Log out',
                                  fontSize: 18,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                AppText(
                                  text:
                                  'Are you sure you want to logout?',
                                  fontSize: 12,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w300,
                                ),
                                SizedBox(height: 20),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                width:150,
                                decoration: BoxDecoration(
                                  gradient: AppGradients.commonGradient,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor: Colors.transparent,
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: const AppText(text:'No',fontSize: 14,color: AppColors.white,fontWeight: FontWeight.w600,),
                                ),
                              ),
                              Container(
                                width:150,
                                decoration: BoxDecoration(
                                 color: AppColors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor: Colors.transparent,
                                  ),
                                  onPressed: () async{
                                    tokenService.removeStorage();

                                    // Navigator.pushReplacementNamed(context, SplashScreen.routeName);
                                    Navigator.pop(context);
                                    GoRouter.of(context).push(LoginPage.routeName);
                                    Navigator.pop(context);
                                    commonService.presentToast('Logout successfully');
                                  },
                                  child: const GradientText(
                                      style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600),
                                      "Yes",
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xFF3C70E8), // #3c70e8
                                          Color(0xFF62CFF4),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      )),
                                ),
                              ),

                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: -50,
                    right: MediaQuery.of(context).size.width / 1.8 - 40,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.close, color: AppColors.ashBlack),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showChangePasswordBottomSheet(BuildContext context) async {
    final ScrollController scrollController = ScrollController();
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.black,
      elevation: 4,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
        ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return SingleChildScrollView(
              controller: scrollController,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom,
                      left: 20,
                      right: 20,
                      top: 20,
                    ),
                    child: ReactiveForm(
                      formGroup: passwordForm,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 40),
                          const Center(
                            child: Column(
                              children: [
                                AppText(
                                  text: 'Change Password',
                                  fontSize: 18,
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                AppText(
                                  text:
                                      'Enter details below to change password',
                                  fontSize: 12,
                                  color: AppColors.grey,
                                  fontWeight: FontWeight.w300,
                                ),
                                SizedBox(height: 20),
                              ],
                            ),
                          ),
                          ReactiveTextField(
                            formControlName: 'currentPassword',
                            obscureText: !_isCurrentPasswordVisible,
                            keyboardType: TextInputType.visiblePassword,
                            decoration: InputDecoration(
                              // fillColor: Colors.transparent,
                              // filled: true,
                              labelText: 'Old password',
                              labelStyle: const TextStyle(color: AppColors.grey),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(color:Colors.grey),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(color: Colors.white),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide:
                                    const BorderSide(color: Colors.pinkAccent),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide:
                                    const BorderSide(color: Colors.pinkAccent),
                              ),
                              errorStyle: const TextStyle(
                                color: Colors
                                    .pinkAccent, // Set the color of validation messages to yellow
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isCurrentPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: AppColors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isCurrentPasswordVisible =
                                        !_isCurrentPasswordVisible;
                                  });
                                },
                              ),
                            ),
                            style: TextStyle(color: AppColors.white),
                            validationMessages: {
                              ValidationMessage.required: (error) =>
                                  'Please enter current password',
                              'mismatch': (error) =>
                                  'Current password is incorrect',
                            },
                          ),
                          const SizedBox(height: 20),
                          ReactiveTextField(
                            obscureText: !_isNewPasswordVisible,
                            formControlName: 'newPassword',
                            keyboardType: TextInputType.visiblePassword,
                            decoration: InputDecoration(
                              labelText: 'New password',
                              labelStyle:
                                  const TextStyle(color: AppColors.grey),
                              // fillColor: Colors.black12,
                              // filled: true,
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(color: AppColors.white),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide:
                                    const BorderSide(color: Colors.pinkAccent),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide:
                                    const BorderSide(color: Colors.pinkAccent),
                              ),
                              errorStyle: const TextStyle(
                                color: Colors
                                    .pinkAccent, // Set the color of validation messages to yellow
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isNewPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: AppColors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isNewPasswordVisible =
                                        !_isNewPasswordVisible;
                                  });
                                },
                              ),
                            ),
                            style: TextStyle(color: AppColors.white),
                            validationMessages: {
                              ValidationMessage.required: (error) =>
                                  'Please enter new password',
                              ValidationMessage.minLength: (error) =>
                                  'Password should have minimum 6 characters',
                              ValidationMessage.maxLength: (error) =>
                                  'Password should have maximum 15 characters',
                            },
                          ),
                          const SizedBox(height: 20),
                          ReactiveTextField(
                            obscureText: !_isConfirmPasswordVisible,
                            formControlName: 'confirmPassword',
                            keyboardType: TextInputType.visiblePassword,
                            decoration: InputDecoration(
                              labelText: 'Confirm password',
                              labelStyle: TextStyle(color: AppColors.grey),
                              // fillColor: Colors.black12,
                              // filled: true,
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: AppColors.white),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide:
                                    const BorderSide(color: Colors.pinkAccent),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.0),
                                borderSide:
                                    const BorderSide(color: Colors.pinkAccent),
                              ),
                              errorStyle: const TextStyle(
                                color: Colors
                                    .pinkAccent, // Set the color of validation messages to yellow
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isConfirmPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  color: AppColors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isConfirmPasswordVisible =
                                        !_isConfirmPasswordVisible;
                                  });
                                },
                              ),
                            ),
                            style: const TextStyle(color: AppColors.white),
                            validationMessages: {
                              ValidationMessage.required: (error) =>
                                  'Please enter confirm password',
                              ValidationMessage.mustMatch: (error) =>
                                  'Passwords do not match',
                            },
                          ),
                          const SizedBox(height: 20),
                          ReactiveFormConsumer(
                            builder: (context, form, child) {
                              return  Container(
                                decoration: BoxDecoration(
                                  gradient: AppGradients.commonGradient,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                width: double.infinity,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: form.valid
                                      ? () {
                                    changePassword();
                                  }: null,
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 12.0),
                                    child: AppText(
                                      text: 'Save',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: -50,
                    right: MediaQuery.of(context).size.width / 1.8 - 40,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.close, color: AppColors.ashBlack),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> getProfile() async {
    setState(() {
      _isLoading = true;
    });
    user = await tokenService.getUser();
    print("userdata ${user}");
    Map<String, dynamic> params = {'appUserSno': user['appUserSno']};
    print('params$params');
    var result = (await apiService.get("8010", "get_profile", params));
    print("result$result");
    if (result != null && result['data'] != null) {
      profileInfo = result['data'][0];
      print('profileInfo${profileInfo}');
      _isLoading = false;
      setState(() {});
    }
  }

  Future<void> changePassword() async {
    print('passwordForm.value${passwordForm.value}');
    Map<String, dynamic> body = {
      "currentPassword": passwordForm.value['currentPassword'],
      "newPassword": passwordForm.value['confirmPassword'],
      "appUserSno": user['appUserSno']
    };
    print('body$body');
    var result = (await apiService.put("8010", "change_password", body));
    print("result$result");
    if (result != null) {
      if (result['data'] != null) {
        int appUserSno = result['data']['appUserSno'] ?? 0;
        if (appUserSno is int) {
          tokenService.saveUser(user);
          passwordForm.reset();
          // Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) =>
          //     Home()), (Route<dynamic> route) => false);
          Navigator.pop(context);
          commonService.presentToast('Password changed successfully.');
        } else {
          commonService.presentToast("Current Password inValid.");
        }
      }
    } else {}
  }
}
