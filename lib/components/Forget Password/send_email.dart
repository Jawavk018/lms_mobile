import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/Forget%20Password/verify_otp.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../cores/cores.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/commonservice/commonservice.dart';
import '../common/gradient_button_color.dart';
import '../common/app_text.dart';
import '../Splash screen/login.dart';

class SendMailForgetPassword extends StatefulWidget {
  const SendMailForgetPassword({super.key});

  @override
  State<SendMailForgetPassword> createState() => _SendMailForgetPasswordState();
}

class _SendMailForgetPasswordState extends State<SendMailForgetPassword>
    with SingleTickerProviderStateMixin {
  AnimationController? _animationController;
  Animation<double>? _animation;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;
  ApiService? apiService = ApiService();
  var otp;
  bool otp_visible = false;
  var appUserSno;
  CommonService commonService = CommonService();
  TokenService tokenService = TokenService();
  @override
  void initState() {
    otp_visible = false;
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    _animation =
        CurvedAnimation(parent: _animationController!, curve: Curves.easeInOut);
    _animationController!.forward();
  }


  @override
  void dispose() {
    _animationController?.dispose();
    _emailController.dispose();
    super.dispose();
  }

  bool isValidEmail(String value) {
    String patternForEmail = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    RegExp email = RegExp(patternForEmail);
    String patternForMobile = r'^\d{10}$';
    RegExp mobile = RegExp(patternForMobile);
    return email.hasMatch(value) || mobile.hasMatch(value);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return SafeArea(
        child: Scaffold(
      backgroundColor: AppColors.darkBlack,
      body: FadeTransition(
          opacity: _animation!,
          child: ListView(
            children: [
              Image.asset(
                "assets/images/png/ascend.png",
              ),
              Container(
                height: screenSize.height*0.79,
                margin: EdgeInsets.only(top: screenSize.height*0.02),
                decoration: const BoxDecoration(
                    gradient: AppColors.ashColor,
                    borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(80),
                      topRight: Radius.circular(80),
                )),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: AppText(
                            text: "Forgot password?",
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 0),
                          child: AppFullText(
                            textAlign: TextAlign.center,
                            text: "Don’t worry! It happens. Please Enter your email.",
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.grey,
                          ),
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        TextFormField(
                          style: const TextStyle(color: AppColors.white),
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Please enter your registered email/phone';
                            }
                            if (!isValidEmail(value)) {
                              return 'Please enter a valid email';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Image.asset(
                                "assets/images/png/gmail.png",
                                color: AppColors.white, // Set icon color if needed
                              ),
                            ),
                            contentPadding: const EdgeInsets.all(16),
                            hintText: 'Enter email address',
                            hintStyle: const TextStyle(color: AppColors.grey),
                            labelStyle: const TextStyle(color: AppColors.white),
                            fillColor: AppColors.ashGrey,
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: const BorderSide(color: Colors.transparent),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: const BorderSide(color: Colors.transparent),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: const BorderSide(color: Colors.white),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: const BorderSide(color: Colors.pinkAccent),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              borderSide: const BorderSide(color: Colors.pinkAccent),
                            ),
                            errorStyle: const TextStyle(
                              color: Colors.pinkAccent, // Set the color of validation messages to pink
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor: Colors.transparent,
                                  ),
                                  onPressed: () {
                                    GoRouter.of(context).push(LoginPage.routeName);
                                  },
                                  child:  const GradientText(
                                    style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600),
                              "Back",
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
                            ),
                            const SizedBox(width: 14,),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: AppGradients.commonGradient,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor: Colors.transparent,
                                  ),
                                  onPressed: () async{
                                    if (_formKey.currentState!.validate() &&
                                        !_isLoading) {
                                      sendMail();
                                    }
                                  },
                                  child: const AppText(text: "Continue", fontSize: 14,fontWeight: FontWeight.w600,color: AppColors.white,)
                                ),
                              ),
                            ),

                          ],
                        ),

                      ],
                    ),
                  ),
                ),
              )
            ],
          )),
    ));
  }

  sendMail() async {
    setState(() {
      _isLoading = true;
    });

    try {
      Map<String, dynamic> body = {
        "userId": _emailController.text,
        "deviceId": "12345"
      };
      var result = await apiService?.post("8010", "verify_email", body);
      if (result != null) {
        _emailController.clear();
        if (result['data'] != null) {
          otp = result['data']['otp'];
          commonService.presentToast('Your OTP is ' + otp);
          appUserSno = result['data']['appUserSno'];
          otp_visible = true;
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => OtpPage(appUserSno: appUserSno, otp: otp)),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: AppText(text: 'Invalid user id',fontSize: 14,)),
          );
        }
      }
    } catch (e) {
      commonService.presentErrorToast('Something went wrong');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
}
