import 'package:flutter/material.dart';

import '../../cores/cores.dart';
import '../common/app_text.dart';

class TermsConditions extends StatefulWidget {
  const TermsConditions({super.key});

  @override
  State<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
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
              text: 'Terms & Condition',
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              RichText(
                textAlign: TextAlign.justify,
                text: const TextSpan(
                  text: 'Acceptance of Terms: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                  children: [
                    TextSpan(
                      text: 'By accessing or using the Learning & Development Portal, you agree to abide by these Terms and Conditions.',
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
                  text: 'Use of Content: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                  children: [
                    TextSpan(
                      text: 'All content provided on the Portal, including but not limited to text, graphics, images, and videos, is for informational purposes only. The content is the property and is protected by copyright laws.',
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
                  text: 'User Accounts: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                  children: [
                    TextSpan(
                      text: 'To access certain features of the Portal, you may need to create a user account. You are responsible for maintaining the confidentiality of your account credentials and for all activities that occur under your account.',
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
                  text: 'User Conduct: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                  children: [
                    TextSpan(
                      text: 'You agree to use the Portal only for lawful purposes and in a manner that does not infringe upon the rights of others or restrict or inhibit their use and enjoyment of the Portal. You may not use the Portal to transmit any harmful or unlawful material.',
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
                  text: 'Third-Party Links: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                  children: [
                    TextSpan(
                      text: 'The Portal may contain links to third-party websites or resources. is not responsible for the content, accuracy, or availability of these external sites and resources. You acknowledge and agree that shall not be liable for any damages or loss arising from your use of any third-party website or resource.',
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
                  text: 'Limitation of Liability: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                  children: [
                    TextSpan(
                      text: 'In no event shall be liable for any indirect, incidental, special, or consequential damages arising out of or in any way connected with your use of the Portal, whether based on contract, tort, strict liability, or any other legal theory.',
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
                  text: 'Changes to Terms: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                  children: [
                    TextSpan(
                      text: 'update these Terms and Conditions at any time without prior notice. Your continued use of the Portal after any such changes constitutes your acceptance of the revised Terms and Conditions.',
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
                  text: 'Governing Law: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                  children: [
                    TextSpan(
                      text: 'These Terms and Conditions shall be governed by and construed in accordance with the Indian Laws, without regard to its conflict of law provisions.',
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
      ),
    );
  }
}
