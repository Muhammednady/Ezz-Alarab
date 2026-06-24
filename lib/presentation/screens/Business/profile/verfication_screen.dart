import 'dart:developer';

import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/package.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/widget/empty_verfication.dart';
import 'package:ezzalarab/presentation/widgets/back_btn.dart';
import 'package:flutter/material.dart';
import 'widget/verfication_package_body.dart';

class VerficationScreen extends StatefulWidget {
  const VerficationScreen({super.key});

  @override
  State<VerficationScreen> createState() => _VerficationScreenState();
}

class _VerficationScreenState extends State<VerficationScreen> {
  String? selectedPackage;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    bool isEmpty = true;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: AppBackButton(space: 8.0),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      translateLang(context, "verification_package"),
                      style: AppTextStyles.styles18w700.copyWith(
                        fontFamily: AppTextStyles.ibmArabic,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
                const SizedBox(height: 10.0),
              ],
            ),
          ),
          const SizedBox(height: 15.0),
          Expanded(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.0),
                  topRight: Radius.circular(24.0),
                ),
                border: Border.all(color: AppColors.borderColor, width: 1.0),
              ),
              child:
                  isEmpty
                      ? const EmptyVerfication()
                      : VerificationPackageBody(
                        packages: PackagesList.getPackages(context),
                        selectedPackage: selectedPackage,
                        onPackageSelected: (package) {
                          setState(() {
                            selectedPackage = package;
                          });
                          log('Selected package: $package');
                        },
                      ),
            ),
          ),
        ],
      ),

      // persistentFooterButtons: [
      //   CustomElevatedButton(
      //     fun: () {
      //       print('Continue with $selectedPackage');
      //       Navigator.pushNamed(context, AppPagesNames.CHECKOUT);
      //       // _editProfile();
      //     },
      //     background: AppColors.primaryColor,
      //     text: translateLang(context, "save"),
      //   ),
      // ],
    );
  }
}
