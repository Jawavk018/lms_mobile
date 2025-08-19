import 'package:flutter/material.dart';

import '../../cores/cores.dart';
import '../common/app_text.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlack,
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: AppColors.white, //change your color here
        ),
        backgroundColor: AppColors.black,
        automaticallyImplyLeading: true,
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppText(
              text: 'Privacy Policy',
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            )
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            RichText(
              textAlign: TextAlign.justify,
              text: const TextSpan(
                text: 'Information Collection: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.purple,
                ),
                children: [
                  TextSpan(
                    text: 'We collect limited personal information when you register for an account and make purchases on our platform.',
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: AppColors.grey,

                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            RichText(
              textAlign: TextAlign.justify,
              text: const TextSpan(
                text: 'Data Usage: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.purple,
                ),
                children: [
                  TextSpan(
                    text: 'Your information is used to provide our services, communicate with you, and improve our offerings. We do not sell or share your data with third parties for marketing purposes.',
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            RichText(
              textAlign: TextAlign.justify,
              text: const TextSpan(
                text: 'Data Security: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.purple,
                ),
                children: [
                  TextSpan(
                    text: 'We value your trust in providing us with your Personal Information, thus we are striving to use commercially acceptable means of protecting it. But remember that no method of transmission over the internet, or method of electronic storage is 100% secure and reliable, and we cannot guarantee its absolute security.',
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            RichText(
              textAlign: TextAlign.justify,
              text: const TextSpan(
                text: 'Your Choices: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.purple,
                ),
                children: [
                  TextSpan(
                    text: 'You can update your account information and communication preferences at any time.',
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            RichText(
              textAlign: TextAlign.justify,
              text: const TextSpan(
                text: 'Changes to Policy: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.purple,
                ),
                children: [
                  TextSpan(
                    text: 'We may update our privacy policy, and any changes will be posted on this page.',
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
