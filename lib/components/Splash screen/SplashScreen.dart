import 'package:flutter/material.dart';
import 'package:lms/components/Home/welcome_page.dart';
import 'package:lms/components/Splash%20screen/intro_screen.dart';
import 'package:lms/components/Trainer%20Dashboard/trainer_dashboard.dart';
import 'package:lms/cores/cores.dart';
import 'package:lms/routes/app_router.dart';
import 'package:lms/service/tokenservice/tokenservice.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash';

  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  TokenService tokenService =TokenService();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();

    _animation.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        var user= await tokenService.getUser();
        setState(() {});
          if(user != null){
            print("userRole$user");
            if(user['roleValue'] == 'Trainer'){
              Navigator.push(context, MaterialPageRoute(builder: (context) => const TrainerDashboard(),));
            }
            else if(user['roleValue'] == 'Organization'){
              Navigator.push(context, MaterialPageRoute(builder: (context) => const TrainerDashboard(),));
            }
            else{
              Navigator.push(context, MaterialPageRoute(builder: (context) => const WelcomePage(),));
              // AppRouter.navigateToWelcomePage();
            }
          }else{
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>  const IntroScreen()),
            );
          }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset("assets/images/png/ascend-splash.png"),
            ],
          ),
        ),
      ),
    );
  }
}
