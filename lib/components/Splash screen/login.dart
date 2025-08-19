import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lms/components/Forget%20Password/send_email.dart';
import 'package:lms/components/Splash%20screen/SplashScreen.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/components/Registration/registeration_page.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/service/commonservice/commonservice.dart';
import '../../blocs/login_bloc/login_bloc.dart';
import '../Terms & Privacy/terms_conditions.dart';
import '../common/gradient_button_color.dart';

class LoginPage extends StatefulWidget {
  static const String routeName = '/login';

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  AnimationController? _animationController;
  Animation<double>? _animation;
  bool _isLoading = false; // Define a boolean to track loading state
  CommonService commonService = CommonService();
  LoginBloc loginBloc = LoginBloc();
  bool isPasswordVisible = false;
  bool isSwitched = false;
  var textValue = 'Switch is OFF';
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );
    _animation =
        CurvedAnimation(parent: _animationController!, curve: Curves.easeInOut);
    _animationController!.forward();
  }

  void toggleSwitch(bool value) {
    if(isSwitched == false)
    {
      setState(() {
        isSwitched = true;
        textValue = 'Switch Button is ON';
      });
      print('Switch Button is ON');
    }
    else
    {
      setState(() {
        isSwitched = false;
        textValue = 'Switch Button is OFF';
      });
      print('Switch Button is OFF');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) => loginBloc,
      child: Scaffold(
        backgroundColor: AppColors.darkBlack,
        body: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is PasswordVisible) {
              isPasswordVisible = true;
            }
            if (state is PasswordHidden) {
              isPasswordVisible = false;
            }
          },
          builder: (BuildContext context, LoginState state) {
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
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: <Widget>[
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 6),
                                child: AppText(
                                  text: "Sign in to your account",
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.white,
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 0),
                                child: AppText(
                                  text: "To Start your career",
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
                                    final isValidEmail =
                                        RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
                                            .hasMatch(value!);
                                    final isValidMobileNumber =
                                        RegExp(r'^\d{10}$').hasMatch(value);
                                    if (value.isEmpty) {
                                      return 'Please enter your email';
                                    }
                                    if (!isValidEmail && !isValidMobileNumber) {
                                      return 'Please enter a valid email or mobile number';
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
                                    // labelText: 'Email / Phone',
                                    hintText: 'Email / Phone',
                                    hintStyle: const TextStyle(color: AppColors.grey),
                                    fillColor: AppColors.ashGrey,
                                    filled: true,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide: const BorderSide(color: Colors.transparent),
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
                                controller: _passwordController,
                                obscureText: !isPasswordVisible,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter your password';
                                  }
                                  if (value.length < 6) {
                                    return 'Password must be at least 6 characters long';
                                  }
                                  return null;
                                },
                                keyboardType: TextInputType.visiblePassword,
                                decoration: InputDecoration(
                                  suffixIcon: IconButton(
                                      icon: isPasswordVisible
                                          ? const Icon(Icons.visibility_outlined,
                                              color: AppColors.grey)
                                          : const Icon(Icons.visibility_off_outlined,
                                              color: AppColors.grey),
                                      onPressed: () {
                                        loginBloc.add(TogglePasswordVisibility(
                                            !isPasswordVisible));
                                      }),
                                  contentPadding: const EdgeInsets.all(16),
                                  hintText: 'Password',
                                  hintStyle: const TextStyle(color: AppColors.grey),
                                  labelStyle:
                                      const TextStyle(color: AppColors.white),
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
                                ),
                              ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Switch(
                                        onChanged: toggleSwitch,
                                        value: isSwitched,
                                        activeColor: Colors.white,
                                        activeTrackColor: Colors.grey[900],
                                        inactiveThumbColor: Colors.grey[800],
                                        inactiveTrackColor: Colors.grey[900],
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          toggleSwitch(!isSwitched); // Toggles the switch when text is tapped
                                        },
                                        child: const AppText(
                                          text: "Remember me",
                                          fontSize: 14,
                                          color: AppColors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const SendMailForgetPassword()),
                                      );
                                    },
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(vertical: 16),
                                      child: AppText(
                                        fontStyle: TextStyle(
                                            decoration: TextDecoration.underline,
                                            color: AppColors.white,
                                            decorationColor: AppColors.white
                                        ),
                                        text: "Forgot password?",
                                        fontSize: 14,
                                        fontWeight: FontWeight.w300,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              BlocConsumer<LoginBloc, LoginState>(
                                listener: (context, state) {
                                  if (state is LoginSubmitState) {
                                    if (state.loginStatus) {
                                      commonService.presentToast(state.msg);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const SplashScreen()),
                                      );
                                    } else {
                                      commonService.presentErrorToast(state.msg);
                                    }
                                  } else if (state is ErrorStates) {
                                    commonService.presentErrorToast(state.msg);
                                  }
                                },
                                builder: (context, state) {
                                  return Container(
                                    // width: 200,
                                    decoration: BoxDecoration(
                                      gradient: AppGradients.commonGradient,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          elevation: 0,
                                          backgroundColor: Colors.transparent),
                                      onPressed: () {
                                        if (_formKey.currentState!.validate() &&
                                            !_isLoading) {
                                          loginBloc.add(LoginSubmitEvent(
                                              _emailController.text,
                                              _passwordController.text));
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
                                              text: 'Sign in now',
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                child:
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(right: 8.0),
                                      child: AppText(
                                        text: "Don\'t have an account?",
                                        fontSize: 14,
                                        color: AppColors.white,
                                        fontWeight: FontWeight.w200,
                                      ),
                                    ),
                                    InkWell(
                                      child: const AppText(
                                          text: "Sign up",
                                          fontSize: 14,
                                          color: AppColors.white,
                                          fontWeight: FontWeight.w500),
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const RegistrationPage(role:'')),
                                        );
                                      },
                                    )
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Card(
                                      color: Colors.black,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        side: BorderSide(
                                          color: AppColors.grey.withOpacity(0.3),
                                        ), // Set the border color and width
                                        borderRadius: BorderRadius.circular(
                                            12), // Set border radius if needed
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(18.0),
                                        child: Column(
                                          children: [
                                            Image.asset(
                                                'assets/images/png/join-learner.png'),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            const AppText(
                                              text: "Join as Learner",
                                              fontSize: 14,
                                              color: AppColors.white,
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                             GestureDetector(
                                               onTap: () {
                                                 Navigator.push(
                                                   context,
                                                   MaterialPageRoute(
                                                       builder: (context) =>
                                                       const RegistrationPage(role:'Learner')),
                                                 );
                                               },
                                               child: const AppText(
                                              text: "Join now",
                                                 fontSize: 14,
                                                fontStyle: TextStyle(
                                                    decoration:
                                                        TextDecoration.underline,
                                                    color: AppColors.grey,
                                                    decorationColor:
                                                        AppColors.grey),
                                             ),
                                             )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Card(
                                      color: Colors.black,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        side: BorderSide(
                                          color: AppColors.grey.withOpacity(0.3),
                                        ), // Set the border color and width
                                        borderRadius: BorderRadius.circular(
                                            12), // Set border radius if needed
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(18.0),
                                        child: Column(
                                          children: [
                                            Image.asset(
                                                'assets/images/png/join-tutor.png'),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            const AppText(
                                              text: "Join as Tutor",
                                              fontSize: 14,
                                              color: AppColors.white,
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                      const RegistrationPage(role:'Trainer')),
                                                );
                                              },
                                               child: const AppText(
                                                 text: "Join now",
                                                 fontSize: 14,
                                                fontStyle: TextStyle(
                                                    decoration:
                                                        TextDecoration.underline,
                                                    color: AppColors.grey,
                                                    decorationColor:
                                                        AppColors.grey),
                                             ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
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

  bool isValidEmail(String value) {
    String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(value);
  }
}
