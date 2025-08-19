import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/blocs/registration_bloc/registration_bloc.dart';
import 'package:lms/components/Splash%20screen/login.dart';
import 'package:lms/components/Terms%20&%20Privacy/privacy_policy.dart';

import '../../cores/cores.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/common/deviceInfo.dart';
import '../../service/commonservice/commonservice.dart';
import '../common/gradient_button_color.dart';
import '../common/app_text.dart';
import 'otp_page.dart';

class RegistrationPage extends StatefulWidget {
  final String role;
  const RegistrationPage({Key? key, required this.role});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage>
    with SingleTickerProviderStateMixin {
  Animation<double>? _animation;
  AnimationController? _animationController;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstName = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _isPrivacy = TextEditingController();
  final TextEditingController _emailPhoneController = TextEditingController();
  DeviceInfo deviceInfo = DeviceInfo();
  bool _isLoading = false;
  bool _isPrivacyAccepted = false;
  bool otp_visible = false;
  ApiService? apiService = ApiService();
  CommonService commonService = CommonService();
  var appUserSno;
  var otp;
  String? selectedRole;
  List<String> roleList = ["Learner", "Trainer"];

  // After bloc conversion
  RegistrationBloc registrationBloc = RegistrationBloc();

  @override
  void initState() {
    otp_visible = false;
    super.initState();
    selectedRole = roleList.contains(widget.role) ? widget.role : null;

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    _animation =
        CurvedAnimation(parent: _animationController!, curve: Curves.easeInOut);
    _animationController!.forward();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => registrationBloc,
      child: Scaffold(
        backgroundColor: AppColors.darkBlack,
        body: BlocConsumer<RegistrationBloc, RegistrationState>(
          bloc: registrationBloc,
          listener: (context, state) {
            if (state is RegistrationSubmitErrorState) {
              registrationBloc.isLoader = false;
              commonService.presentErrorToast(state.msg);
            }
            if (state is RegistrationOtpNavState) {
              if (state.appUserSno != null && state.otp != null) {
                print("appUserSno");
                print(state.appUserSno);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        OtpPage(appUserSno: state.appUserSno,otp:state.otp),
                  ),
                );
              } else {
                print('Error: appUserSno or otp is null');
              }
            }
          },
          builder: (context, state) {
            return FadeTransition(
              opacity: _animation!,
              child: ListView(
                children: [
                  Image.asset(
                    "assets/images/png/ascend.png",
                  ),
                  Container(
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
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: AppText(
                                text: "Sign up to your account",
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white,
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 0),
                              child: AppFullText(
                                textAlign: TextAlign.center,
                                text:
                                    "Excited to embark on your learning journey? Let's get started! Fill in your details below.Join our community and unlock endless possibilities.",
                                fontSize: 12,
                                fontWeight: FontWeight.w200,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(
                              height: 40,
                            ),
                            TextFormField(
                                style: const TextStyle(color: AppColors.white),
                                controller: _firstName,
                                keyboardType: TextInputType.text,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter your first name';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.all(16),
                                  hintText:'First name',
                                  hintStyle: const TextStyle(
                                    color: AppColors.grey,
                                  ),
                                  fillColor: AppColors.ashGrey,
                                  filled: true,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide:
                                        const BorderSide(color: Colors.transparent),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide:
                                        const BorderSide(color: Colors.transparent),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide:
                                        const BorderSide(color: Colors.white),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide: const BorderSide(
                                        color: Colors.pinkAccent),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide: const BorderSide(
                                        color: Colors.pinkAccent),
                                  ),
                                  errorStyle: const TextStyle(
                                    color: Colors
                                        .pinkAccent, // Set the color of validation messages to yellow
                                  ),
                                )),
                            const SizedBox(height: 20),
                            TextFormField(
                                style: const TextStyle(color: AppColors.white),
                                controller: _lastName,
                                keyboardType: TextInputType.text,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter your last name';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.all(16),
                                  hintText:'Last name',
                                  hintStyle: const TextStyle(
                                    color: AppColors.grey,
                                  ),
                                  fillColor: AppColors.ashGrey,
                                  filled: true,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide:
                                        const BorderSide(color: Colors.transparent),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide:
                                        const BorderSide(color: Colors.transparent),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide:
                                        const BorderSide(color: Colors.white),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide: const BorderSide(
                                        color: Colors.pinkAccent),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide: const BorderSide(
                                        color: Colors.pinkAccent),
                                  ),
                                  errorStyle: const TextStyle(
                                    color: Colors
                                        .pinkAccent, // Set the color of validation messages to yellow
                                  ),
                                )),
                            const SizedBox(height: 20),
                            TextFormField(
                                style: const TextStyle(color: AppColors.white),
                                controller: _emailPhoneController,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value){
                                  final isValidEmail = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value!);
                                  final isValidMobileNumber = RegExp(r'^\d{10}$').hasMatch(value);
                                  if (value.isEmpty) {
                                    return 'Please enter your email';
                                  }
                                  if (!isValidEmail && !isValidMobileNumber) {
                                    return 'Please enter a valid email or mobile number';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.all(16),
                                  hintText:'Email / Phone',
                                  hintStyle: const TextStyle(
                                    color: AppColors.grey,
                                  ),
                                  fillColor: AppColors.ashGrey,
                                  filled: true,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide:
                                        const BorderSide(color: Colors.transparent),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide:
                                        const BorderSide(color: Colors.transparent),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide:
                                        const BorderSide(color: Colors.white),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide: const BorderSide(
                                        color: Colors.pinkAccent),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                    borderSide: const BorderSide(
                                        color: Colors.pinkAccent),
                                  ),
                                  errorStyle: const TextStyle(
                                    color: Colors
                                        .pinkAccent, // Set the color of validation messages to yellow
                                  ),
                                )),
                            const SizedBox(height: 20),
                            widget.role.isNotEmpty? TextFormField(
                                style: const TextStyle(color: AppColors.white),
                                keyboardType: TextInputType.text,
                                enabled: false,
                                decoration: InputDecoration(
                                  disabledBorder: const OutlineInputBorder(borderSide: BorderSide(color: AppColors.grey),borderRadius: BorderRadius.all(Radius.circular(10))),
                                  contentPadding: const EdgeInsets.all(16),
                                  labelText: widget.role,
                                  labelStyle:
                                  const TextStyle(color: AppColors.grey),
                                  fillColor: AppColors.ashGrey,
                                  filled: true,
                                )) : FormField<String>(
                              builder: (FormFieldState<String> state) {
                                return InputDecorator(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: AppColors.ashGrey,
                                    hintText: "Select role",
                                    hintStyle: const TextStyle(color: Colors.white),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide:  BorderSide(color:Colors.transparent),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide:  BorderSide(color:Colors.transparent),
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
                                      color: Colors.pinkAccent,
                                    ),
                                    errorText: state.hasError ? state.errorText : null,
                                  ),
                                  isEmpty: selectedRole == null || selectedRole == '',
                                  child: DropdownButtonHideUnderline(
                                    child: Container(
                                      height: 25.0,
                                      padding: const EdgeInsets.symmetric(vertical: 0.0),
                                      child: DropdownButton<String>(
                                        value: roleList.contains(selectedRole) ? selectedRole : null,
                                        style: const TextStyle(fontSize: 14, color: Colors.white),
                                        elevation: 10,
                                        dropdownColor: Colors.black,
                                        focusColor: AppColors.white,
                                        items: roleList.map((String role) {
                                          return DropdownMenuItem<String>(
                                            value: role,
                                            child: Text(
                                              role,
                                              style: const TextStyle(color: Colors.white),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (widget.role == 'Trainer' || widget.role == 'Learner')
                                            ? null
                                            : (String? newValue) {
                                          setState(() {
                                            selectedRole = newValue;
                                            state.didChange(newValue);
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please select a role';
                                }
                                return null;
                              },
                              initialValue: roleList.contains(selectedRole) ? selectedRole : null,
                            ),
                            const SizedBox(height: 20),
                            Container(
                              // width: 200,
                              decoration: BoxDecoration(
                                gradient: AppGradients.commonGradient,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor:Colors.transparent,),
                                onPressed: () {
                                  if (_formKey.currentState!.validate() &&
                                      !_isLoading) {
                                    registrationBloc.add(
                                        RegistrationSubmitEvent(
                                            _firstName.text,
                                            _lastName.text,
                                            _emailPhoneController.text,
                                            selectedRole.toString()
                                        ));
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
                                            ))
                                        : Container(),
                                    const Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 8),
                                      child: AppText(
                                        text: 'Signup now',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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
                                      text: "Already have an account?",
                                      fontSize: 14,
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w200),
                                ),
                                InkWell(
                                  child: const AppText(
                                    text: "Sign In",
                                    fontSize: 14,
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  onTap: () {
                                    GoRouter.of(context)
                                        .push(LoginPage.routeName);
                                  },
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String? emailOrMobileValidator(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    final isValidEmail = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value);
    final isValidMobileNumber = RegExp(r'^\d{10}$').hasMatch(value);
    if (!isValidEmail && !isValidMobileNumber) {
      return 'Please enter a valid email or mobile number';
    }
    return null;
  }

  bool isValidEmail(String value) {
    String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(value);
  }
}

class CustomCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;

  const CustomCheckbox({
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              border: Border.all(
                color: value ? Colors.white : Colors.white, // Set border color
              ),
              color: value ? Colors.white : Colors.transparent,
            ),
            child: value
                ? const Icon(
                    Icons.check,
                    size: 16.0,
                    color: Colors.black, // Set check color
                  )
                : const SizedBox(width: 16.0, height: 16.0),
          ),
          const SizedBox(width: 8),
          RichText(
            text: TextSpan(
              text: 'Accept the terms and ',
              style: const TextStyle(
                  color: AppColors.white, fontWeight: FontWeight.w300),
              children: [
                TextSpan(
                  text: 'Privacy Policy',
                  style: const TextStyle(
                      color: AppColors.white, fontWeight: FontWeight.w500),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const PrivacyPolicy()),
                      );
                    },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
