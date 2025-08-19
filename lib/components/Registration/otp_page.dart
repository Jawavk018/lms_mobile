import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

import '../../blocs/register_otp_bloc/register_otp_bloc.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/commonservice/commonservice.dart';
import '../../service/tokenservice/tokenservice.dart';
import '../common/gradient_button_color.dart';
import '../common/app_button.dart';
import 'createpassword_for_registration.dart';

class OtpPage extends StatefulWidget {
  final int appUserSno;
  final String otp;
  const OtpPage({
    required this.appUserSno,
    required this.otp,
    super.key,
  });

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> with SingleTickerProviderStateMixin {
  Animation<double>? _animation;
  AnimationController? _animationController;
  final _formKey = GlobalKey<FormState>();
  OtpFieldController otpbox = OtpFieldController();
  String pin = '';
  TokenService tokenService = TokenService();
  var user;
  bool _isLoading = false;
  // var appUserSno;
  ApiService? apiService = ApiService();
  CommonService commonService = CommonService();
  RegisterOtpBloc registerOtpBloc = RegisterOtpBloc();

  @override
  void initState() {
    // registerOtpBloc.add(GetUserEvent());
    getUser();
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    _animation =
        CurvedAnimation(parent: _animationController!, curve: Curves.easeInOut);
    _animationController!.forward();
  }

  getUser() async {
    user = await tokenService.getUser();
    print("userrrrrr ${user}");
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return BlocProvider(
      create: (context) => registerOtpBloc,
      child: Scaffold(
        backgroundColor: AppColors.darkBlack,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: AppColors.white),
          backgroundColor: AppColors.darkBlack,
          title: const Align(
              alignment: Alignment.topLeft,
              child: AppText(
                text: "Back",
                fontSize: 16,
                color: AppColors.white,
              )),
        ),
        body: BlocConsumer<RegisterOtpBloc, RegisterOtpState>(
          bloc: registerOtpBloc,
          listener: (context, state) {
            if (state is ToastState) {
              commonService.presentErrorToast(state.errorMsg);
            }
            if (state is OtpSubmitState) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CreatePasswordForRegister(
                      appUserSno: widget.appUserSno, isRegister: true),
                ),
              );
              // }
            } else if (state is GetUserState) {
              otpbox.set(state.otp);
            }
          },
          builder: (context, state) {
            return FadeTransition(
              opacity: _animation!,
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(
                              height: 50,
                            ),
                            const Center(
                              child: AppText(
                                  text: 'Verify OTP',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.white),
                            ),
                            Image.asset("assets/images/png/otp.png"),
                            const SizedBox(
                              height: 20,
                            ),
                            const AppText(
                                textAlign: TextAlign.center,
                                text:
                                    'Enter the 4-Digit code we have sent to your mail or phone',
                                fontSize: 12,
                                fontWeight: FontWeight.w200,
                                color: AppColors.white),
                            const SizedBox(
                              height: 20,
                            ),
                            OTPTextField(
                              controller: otpbox,
                              length: 4,
                              otpFieldStyle: OtpFieldStyle(
                                  backgroundColor: Colors.transparent,
                                  focusBorderColor: AppColors.blueGradient,
                                  borderColor: AppColors.white,
                                  enabledBorderColor: AppColors.white),
                              width: MediaQuery.of(context).size.width,
                              fieldWidth: 50,
                              style: const TextStyle(
                                  fontSize: 17, color: AppColors.white
                                  // fontWeight: FontWeight.w900
                                  ),
                              textFieldAlignment: MainAxisAlignment.spaceAround,
                              fieldStyle: FieldStyle.box,
                              outlineBorderRadius: 8,
                              onChanged: (val) {
                                print(val.length);
                                pin = val.toString();
                                registerOtpBloc
                                    .add(OtpCheckEvent(val.toString()));
                              },
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(right: 5.0),
                                  child: AppText(
                                      text: "Didn’t get the code?",
                                      fontSize: 14,
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w200),
                                ),
                                InkWell(
                                  child: const AppText(
                                    text: "Resend Code",
                                    fontSize: 14,
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  onTap: () {

                                  },
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 50,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                gradient: AppGradients.commonGradient,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor:Colors.transparent),
                                onPressed: () {
                                  if (_formKey.currentState!.validate() &&
                                      !_isLoading) {
                                    setPassword(pin);
                                  }
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _isLoading
                                        ? const SizedBox(
                                            height: 15,
                                            width: 15,
                                            child: CircularProgressIndicator(
                                              color: AppColors.white,
                                            )) // Show CircularProgressIndicator when loading
                                        : Container(),
                                    const Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 8),
                                      child: AppText(
                                        text: 'Verify',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String hideOtpContent(String phoneOrMail) {
    if (phoneOrMail.length <= 4) {
      return phoneOrMail; // Return the phone number if it's 4 characters or fewer
    } else {
      String masked = '';
      for (int i = 0; i < phoneOrMail.length - 4; i++) {
        masked += '*'; // Replace characters before the last 4 digits with '*'
      }
      masked += phoneOrMail
          .substring(phoneOrMail.length - 4); // Append the last 4 digits
      return masked;
    }
  }

  setPassword(value) async {
    setState(() {
      _isLoading = true;
    });
    try {
      Map<String, dynamic> body = {
        "appUserSno": widget.appUserSno,
        "otp": value,
        "deviceId": "12345"
      };
      print(body);
      var result = await apiService?.put("8010", "verify_otp", body);

      if (result != null) {
        if (result['data'] != null) {
          bool isInValid = result['data']['isInValid'] ?? false;
          if (isInValid) {
            print(isInValid);
            commonService.presentErrorToast("Please enter valid OTP.");
          } else {
            commonService.presentToast("Verification Success.");
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CreatePasswordForRegister(appUserSno: widget.appUserSno, isRegister: true)),
            );
          }
        } else {
          commonService.presentErrorToast("Something went wrong");
        }
      }
    } catch (e) {
      commonService.presentErrorToast("Something went wrong");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
}
