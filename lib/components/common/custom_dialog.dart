import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms/components/common/app_button.dart';
import 'package:lms/components/common/app_image_asset.dart';
import 'package:lms/components/common/app_text.dart';
import 'package:lms/cores/cores.dart';
import '../../service/commonservice/commonservice.dart';
import '../../service/tokenservice/tokenservice.dart';
import '../Splash screen/login.dart';

class CustomDialog extends StatelessWidget {
  final String assetPath;
  final String title;
  final Color titleColor;
  final Color subtitleColor;
  final String subtitleOne;
  final String subtitleTwo;
  final bool isTwoBtn;
  final Function onpressed;

  CustomDialog({super.key, required this.assetPath,required this.title,required this.subtitleOne,
    required this.subtitleTwo,required this.isTwoBtn, required this.titleColor, required this.subtitleColor,required this.onpressed});
  @override
  Widget build(BuildContext context) {
    TokenService tokenService = TokenService();
    CommonService commonService = CommonService();

    return SizedBox(
      width: 290,
      height: 368,
      child: AlertDialog(
        backgroundColor: AppColors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top:87),
              child:  ImageAsset(assetPath: assetPath,width: 104,height: 104,),
            ),
             AppText(text: title, fontSize:20,color:titleColor),
            Padding(
              padding: const EdgeInsets.only(top:0,bottom: 12),
              child:  Column(
                children: [
                  AppText(
                      text: subtitleOne,
                      fontSize: 14,
                      color: subtitleColor,
                      textAlign: TextAlign.center),
                  AppText(
                      text: subtitleTwo,
                      fontSize: 14,
                      color: subtitleColor,
                      textAlign: TextAlign.center),
                ],
              ),
            ),
            isTwoBtn ?  Padding(
              padding: const EdgeInsets.only(top:10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.purple),
                      foregroundColor:AppColors.grey,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const AppText(text: 'No',fontSize: 14,color: AppColors.grey,),
                  ),
                  FilledButton(
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all<Color>(const Color(0xFF673AB7)), // Set the background color here
                    ),
                    onPressed:() async{
                      await tokenService.removeStorage();
                      Navigator.pop(context);
                      // Navigator.pushReplacementNamed(context, SplashScreen.routeName);
                      GoRouter.of(context).push(LoginPage.routeName);
                      commonService.presentToast('Logout successfully');
                    },
                    child: const AppText(text: 'Yes',fontSize: 14,color: AppColors.white,),
                  ),
                  // AppButton(label: 'Yes',roundness:10,width:102,fontSize: 13,height: 32,color: AppColors.purple,onPressed:onpressed
                  // ),
                ],
              ),
            ):
              AppButton(label: 'Okay',roundness:10,width:207,height: 32,color: AppColors.purple,onPressed: onpressed)
          ],
        ),
      ),
    );
  }
}