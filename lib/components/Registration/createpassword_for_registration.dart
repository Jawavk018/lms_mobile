import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lms/components/Splash%20screen/login.dart';
import 'package:lms/cores/cores.dart';
import 'package:reactive_forms/reactive_forms.dart';
import '../../blocs/create_new_password_bloc/create_newpassword_bloc.dart';
import '../../service/apiservice/apiservice.dart';
import '../../service/commonservice/commonservice.dart';
import '../../service/tokenservice/tokenservice.dart';
import '../common/gradient_button_color.dart';
import '../common/app_text.dart';

class CreatePasswordForRegister extends StatefulWidget {
  static const String routeName = '/createpassword_for_registration';
  final int? appUserSno;
  bool isRegister;
  CreatePasswordForRegister(
      {super.key, required this.isRegister, this.appUserSno});

  @override
  State<CreatePasswordForRegister> createState() =>
      _CreatePasswordForRegisterState();
}

class _CreatePasswordForRegisterState extends State<CreatePasswordForRegister>
    with SingleTickerProviderStateMixin {
  CreateNewPasswordBloc createNewPasswordBloc = CreateNewPasswordBloc();
  bool isConformPasswordShow = false;
  bool isPasswordShow = false;
  final form = FormGroup({
    'newPassword': FormControl<String>(
      value: '',
      validators: [
        Validators.required,
        Validators.minLength(8),
        Validators.pattern(
            r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[!@#\$%^&*()_+{}|:"<>?/~`])'),
      ],
    ),
    'confirmPassword': FormControl<String>(
      value: '',
      validators: [
        Validators.required,
        Validators.minLength(8),
        Validators.pattern(
            r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[!@#\$%^&*()_+{}|:"<>?/~`])'),
      ],
    ),
  }, validators: [
    Validators.mustMatch('newPassword', 'confirmPassword')
  ]);
  bool isLoading = false;
  bool _isLoading = false;
  AnimationController? _animationController;
  Animation<double>? _animation;
  CommonService commonService = CommonService();
  var user;
  TokenService tokenService = TokenService();
  ApiService? apiService = ApiService();
  bool isPasswordVisible = false;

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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) => createNewPasswordBloc,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.darkBlack,
          body: FadeTransition(
            opacity: _animation!,
            child: ListView(
            children: [
              Image.asset(
                "assets/images/png/ascend.png",
              ),
              ReactiveForm(
                formGroup: form,
                child: Container(
                  decoration: const BoxDecoration(
                      gradient: AppColors.ashColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(80),
                        topRight: Radius.circular(80),
                      )),
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: height * 0.03, vertical: height * 0.09),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppText(
                            text: widget.isRegister == false
                                ? 'Reset password'
                                : 'Create New password',
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                          const AppText(text: "Please enter a new password", fontSize: 12,color: AppColors.grey,),
                          SizedBox(height: height * 0.025),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Padding(
                              //   padding:
                              //   EdgeInsets.symmetric(vertical: height * 0.01),
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.end,
                              //     children: [
                              //       BlocBuilder<CreateNewPasswordBloc,
                              //           CreateNewPasswordState>(
                              //         builder: (context, state) {
                              //           print("");
                              //           return SizedBox(
                              //             width: height * 0.07,
                              //             child: Row(
                              //               mainAxisAlignment:
                              //               MainAxisAlignment.spaceEvenly,
                              //               children: [
                              //                 Container(
                              //                   decoration: BoxDecoration(
                              //                       borderRadius:
                              //                       const BorderRadius.all(
                              //                           Radius.circular(10)),
                              //                       color: createNewPasswordBloc
                              //                           .passwordStrength ==
                              //                           1
                              //                           ? AppColors.red
                              //                           : createNewPasswordBloc
                              //                           .passwordStrength ==
                              //                           2
                              //                           ? AppColors.yellow
                              //                           : createNewPasswordBloc
                              //                           .passwordStrength ==
                              //                           3
                              //                           ? AppColors.yellow
                              //                           : createNewPasswordBloc
                              //                           .passwordStrength ==
                              //                           4
                              //                           ? AppColors
                              //                           .green
                              //                           : AppColors
                              //                           .grey),
                              //                   width: width * 0.03,
                              //                   height: height * 0.005,
                              //                 ),
                              //                 Container(
                              //                   decoration: BoxDecoration(
                              //                       borderRadius:
                              //                       const BorderRadius.all(
                              //                           Radius.circular(10)),
                              //                       color: createNewPasswordBloc
                              //                           .passwordStrength ==
                              //                           2
                              //                           ? AppColors.yellow
                              //                           : createNewPasswordBloc
                              //                           .passwordStrength ==
                              //                           3
                              //                           ? AppColors.yellow
                              //                           : createNewPasswordBloc
                              //                           .passwordStrength ==
                              //                           4
                              //                           ? AppColors.green
                              //                           : AppColors.grey),
                              //                   width: width * 0.03,
                              //                   height: height * 0.005,
                              //                 ),
                              //                 Container(
                              //                   decoration: BoxDecoration(
                              //                       borderRadius:
                              //                       const BorderRadius.all(
                              //                           Radius.circular(10)),
                              //                       color: createNewPasswordBloc
                              //                           .passwordStrength ==
                              //                           3
                              //                           ? AppColors.yellow
                              //                           : createNewPasswordBloc
                              //                           .passwordStrength ==
                              //                           4
                              //                           ? AppColors.green
                              //                           : AppColors.grey),
                              //                   width: width * 0.03,
                              //                   height: height * 0.005,
                              //                 ),
                              //                 Container(
                              //                   decoration: BoxDecoration(
                              //                       borderRadius:
                              //                       const BorderRadius.all(
                              //                           Radius.circular(10)),
                              //                       color: createNewPasswordBloc
                              //                           .passwordStrength ==
                              //                           4
                              //                           ? AppColors.green
                              //                           : AppColors.grey),
                              //                   width: width * 0.03,
                              //                   height: height * 0.005,
                              //                 )
                              //               ],
                              //             ),
                              //           );
                              //         },
                              //       )
                              //     ],
                              //   ),
                              // ),
                              BlocConsumer<CreateNewPasswordBloc,
                                  CreateNewPasswordState>(
                                  listener: (context, state) {
                                    if (state is PasswordShow) {
                                      isPasswordShow = true;
                                    }
                                    if (state is PasswordHide) {
                                      isPasswordShow = false;
                                    }
                                  }, builder: (BuildContext context,
                                  CreateNewPasswordState state) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ReactiveTextField<String>(

                                      style:
                                      const TextStyle(color: AppColors.white),
                                      formControlName: 'newPassword',
                                      obscureText: !createNewPasswordBloc.isView,
                                      onChanged: (value) {
                                        form
                                            .control('newPassword')
                                            .markAsTouched();
                                        createNewPasswordBloc.add(
                                            NewPasswordTextChangeEvent(
                                                form.value['newPassword']));
                                      },
                                      validationMessages: {
                                        ValidationMessage.required: (error) =>
                                        'Password is required',
                                        ValidationMessage.pattern: (error) =>
                                        'Please Enter Valid Password',
                                        ValidationMessage.minLength: (error) =>
                                        'Password is required 8 digits',
                                      },
                                      keyboardType: TextInputType.visiblePassword,
                                      decoration: InputDecoration(

                                          floatingLabelBehavior:
                                          FloatingLabelBehavior.never,
                                          filled: true,
                                          hintText: widget.isRegister == false
                                              ? "New password"
                                              : "New Password",
                                          // border: InputBorder.none,
                                          counterText: "",
                                          fillColor: AppColors.ashGrey,
                                          labelStyle: const TextStyle(
                                              color: AppColors.white),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0),
                                            borderSide:
                                            BorderSide(color: Colors.transparent),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0),
                                            borderSide:
                                            BorderSide(color: Colors.transparent),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0),
                                            borderSide:
                                            BorderSide(color: Colors.white),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0),
                                            borderSide: BorderSide(
                                                color: Colors.pinkAccent),
                                          ),
                                          focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0),
                                            borderSide: BorderSide(
                                                color: Colors.pinkAccent),
                                          ),
                                          errorStyle: const TextStyle(
                                            color: Colors.pinkAccent,
                                            // color: AppColors.yellow, // Set the color of validation messages to yellow
                                          ),
                                          contentPadding:
                                          EdgeInsets.all(height * 0.02),
                                          hintStyle: GoogleFonts.poppins(
                                              color: AppColors.white,
                                              fontSize: height * 0.015),
                                          suffix: GestureDetector(
                                              onTap: () {
                                                createNewPasswordBloc.add(
                                                    ToggleNewPasswordVisibility(
                                                        isPasswordShow
                                                            ? true
                                                            : false));
                                              },
                                              child: isPasswordShow
                                                  ? const Icon(Icons.visibility_outlined,
                                                  color: AppColors.grey)
                                                  : const Icon(Icons.visibility_off_outlined,
                                                  color: AppColors.grey),)),
                                    ),
                                    // SizedBox(height: height * 0.02),
                                    // const AppText(
                                    //     text:
                                    //     'Use special characters like !@#&* and have atleast one uppercase letter,lowercase letter and number.',
                                    //     fontSize: 12,
                                    //     fontWeight: FontWeight.w200,
                                    //     color: AppColors.white),
                                  ],
                                );
                              }),
                              SizedBox(height: height * 0.02),
                              // SizedBox(height: height * 0.0),
                              // Padding(
                              //   padding:
                              //   EdgeInsets.symmetric(vertical: height * 0.01),
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.end,
                              //     children: [
                              //       BlocBuilder<CreateNewPasswordBloc,
                              //           CreateNewPasswordState>(
                              //         builder: (context, state) {
                              //           return SizedBox(
                              //             width: height * 0.07,
                              //             child: Row(
                              //               mainAxisAlignment:
                              //               MainAxisAlignment.spaceEvenly,
                              //               children: [
                              //                 Container(
                              //                   decoration: BoxDecoration(
                              //                       borderRadius:
                              //                       const BorderRadius.all(
                              //                           Radius.circular(10)),
                              //                       color: createNewPasswordBloc
                              //                           .conPasswordStrength ==
                              //                           1
                              //                           ? AppColors.red
                              //                           : createNewPasswordBloc
                              //                           .conPasswordStrength ==
                              //                           2
                              //                           ? AppColors.yellow
                              //                           : createNewPasswordBloc
                              //                           .conPasswordStrength ==
                              //                           3
                              //                           ? AppColors.yellow
                              //                           : createNewPasswordBloc
                              //                           .conPasswordStrength ==
                              //                           4
                              //                           ? AppColors
                              //                           .green
                              //                           : AppColors
                              //                           .grey),
                              //                   width: width * 0.03,
                              //                   height: height * 0.005,
                              //                 ),
                              //                 Container(
                              //                   decoration: BoxDecoration(
                              //                       borderRadius:
                              //                       const BorderRadius.all(
                              //                           Radius.circular(10)),
                              //                       color: createNewPasswordBloc
                              //                           .conPasswordStrength ==
                              //                           2
                              //                           ? AppColors.yellow
                              //                           : createNewPasswordBloc
                              //                           .conPasswordStrength ==
                              //                           3
                              //                           ? AppColors.yellow
                              //                           : createNewPasswordBloc
                              //                           .conPasswordStrength ==
                              //                           4
                              //                           ? AppColors.green
                              //                           : AppColors.grey),
                              //                   width: width * 0.03,
                              //                   height: height * 0.005,
                              //                 ),
                              //                 Container(
                              //                   decoration: BoxDecoration(
                              //                       borderRadius:
                              //                       const BorderRadius.all(
                              //                           Radius.circular(10)),
                              //                       color: createNewPasswordBloc
                              //                           .conPasswordStrength ==
                              //                           3
                              //                           ? AppColors.yellow
                              //                           : createNewPasswordBloc
                              //                           .conPasswordStrength ==
                              //                           4
                              //                           ? AppColors.green
                              //                           : AppColors.grey),
                              //                   width: width * 0.03,
                              //                   height: height * 0.005,
                              //                 ),
                              //                 Container(
                              //                   decoration: BoxDecoration(
                              //                       borderRadius:
                              //                       const BorderRadius.all(
                              //                           Radius.circular(10)),
                              //                       color: createNewPasswordBloc
                              //                           .conPasswordStrength ==
                              //                           4
                              //                           ? AppColors.green
                              //                           : AppColors.grey),
                              //                   width: width * 0.03,
                              //                   height: height * 0.005,
                              //                 )
                              //               ],
                              //             ),
                              //           );
                              //         },
                              //       )
                              //     ],
                              //   ),
                              // ),

                              BlocConsumer<CreateNewPasswordBloc,
                                  CreateNewPasswordState>(
                                  listener: (context, state) {
                                    if (state is PasswordVisible) {
                                      isConformPasswordShow = true;
                                    }
                                    if (state is PasswordHidden) {
                                      isConformPasswordShow = false;
                                    }
                                  }, builder: (BuildContext context,
                                  CreateNewPasswordState state) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ReactiveTextField<String>(
                                      style:
                                      const TextStyle(color: AppColors.white),
                                      formControlName: 'confirmPassword',
                                      obscureText: !createNewPasswordBloc.isShow,
                                      onChanged: (value) {
                                        form
                                            .control('confirmPassword')
                                            .markAsTouched();
                                        createNewPasswordBloc.add(
                                            ConPasswordTextChangeEvent(
                                                form.value['newPassword'],
                                                form.value['confirmPassword']));
                                      },
                                      validationMessages: {
                                        ValidationMessage.required: (error) =>
                                        'Confirm password is required',
                                        ValidationMessage.pattern: (error) =>
                                        'Please Enter Valid Password',
                                        ValidationMessage.minLength: (error) =>
                                        'Password is required 8 digits',
                                        ValidationMessage.mustMatch: (error) =>
                                        'Password has Mismatch',
                                      },
                                      keyboardType: TextInputType.visiblePassword,
                                      decoration: InputDecoration(
                                          floatingLabelBehavior:
                                          FloatingLabelBehavior.never,
                                          filled: true,
                                          hintText: "Confirm password",
                                          counterText: "",
                                          fillColor: AppColors.ashGrey,
                                          border: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0),
                                            borderSide:
                                            BorderSide(color: Colors.transparent),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0),
                                            borderSide:
                                            BorderSide(color: Colors.transparent),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0),
                                            borderSide:
                                            const BorderSide(color: Colors.white),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0),
                                            borderSide: const BorderSide(
                                                color: Colors.pinkAccent),
                                          ),
                                          focusedErrorBorder: OutlineInputBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0),
                                            borderSide: const BorderSide(
                                                color: Colors.pinkAccent),
                                          ),
                                          contentPadding:
                                          EdgeInsets.all(height * 0.02),
                                          hintStyle: GoogleFonts.poppins(
                                              color: AppColors.white,
                                              fontSize: height * 0.015),
                                          errorStyle: const TextStyle(
                                            color: Colors
                                                .pinkAccent, // Set the color of validation messages to yellow
                                          ),
                                          suffix: GestureDetector(
                                              onTap: () {
                                                createNewPasswordBloc.add(
                                                    TogglePasswordVisibility(
                                                        isConformPasswordShow
                                                            ? true
                                                            : false));
                                              },
                                              child: isConformPasswordShow
                                                  ? const  Icon(Icons.visibility_outlined,
                                                  color: AppColors.grey)
                                                  : const Icon(Icons.visibility_off_outlined,
                                                  color: AppColors.grey))),
                                    ),
                                  ],
                                );
                              }),
                              SizedBox(height: height * 0.025),
                              ReactiveFormConsumer(
                                  builder: (context, form, child) {
                                    return BlocConsumer<CreateNewPasswordBloc,
                                        CreateNewPasswordState>(
                                      bloc: createNewPasswordBloc,
                                      listener: (context, state) {
                                        if (state is CreateNewPasswordLoadingState) {
                                          isLoading = true;
                                        }
                                        if (state is CreateNewPasswordErrorState) {
                                          isLoading = false;
                                        }
                                        if (state is CreateNewPasswordLoadedState) {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => LoginPage(),
                                            ),
                                          );
                                          commonService.presentToast(
                                              "Password set successfully");
                                        }
                                        if (state is CreateNewPasswordErrorState) {
                                          commonService.presentErrorToast(state.msg);
                                        }
                                      },
                                      builder: (context, state) {
                                        return Container(
                                          decoration: BoxDecoration(
                                            gradient: AppGradients.commonGradient,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                                elevation: 0,
                                                backgroundColor: Colors.transparent),
                                            onPressed: () {
                                              if (form.valid && !isLoading) {
                                                createNewPasswordBloc.add(
                                                    CreateNewPasswordSubmitEvent(
                                                        widget.appUserSno!,
                                                        form.value['newPassword']
                                                            .toString(),
                                                        form.value['confirmPassword']
                                                            .toString()));
                                              }
                                            },
                                            child: Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.center,
                                              children: [
                                                _isLoading
                                                    ? const SizedBox(
                                                    height: 15,
                                                    width: 15,
                                                    child:
                                                    CircularProgressIndicator(
                                                      color: AppColors.white,
                                                    )) // Show CircularProgressIndicator when loading
                                                    : Container(),
                                                Padding(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 8),
                                                  child: AppText(
                                                    text: widget.isRegister == false
                                                        ? 'Reset password'
                                                        : 'Create password',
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
                                    );
                                  })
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
          ),
        ),
      ),
    );
  }
}
