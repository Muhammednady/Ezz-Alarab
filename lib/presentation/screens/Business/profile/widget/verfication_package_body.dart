import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/package.dart';
import 'package:flutter/material.dart';
// import 'package_model.dart'; // استوردي الموديل هنا

class VerificationPackageBody extends StatelessWidget {
  final String? selectedPackage;
  final Function(String)? onPackageSelected;
  final List<PackageModel> packages;

  const VerificationPackageBody({
    Key? key,
    this.selectedPackage,
    this.onPackageSelected,
    required this.packages,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            translateLang(context, 'Powerful_features'),
            style: AppTextStyles.styles18w700,
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 40),
          ...packages.map((package) {
            return Column(
              children: [
                _buildPackageCard(
                  package: package,
                  isPrimary: selectedPackage == package.title,
                ),
                if (package != packages.last) const SizedBox(height: 24),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPackageCard({
    required PackageModel package,
    required bool isPrimary,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isPrimary ? AppColors.primaryColor : AppColors.heavyGrey,
          width: isPrimary ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color:
                isPrimary
                    ? AppColors.primaryColor.withOpacity(0.1)
                    : AppColors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(package.title, style: AppTextStyles.styles18w700),
          const SizedBox(height: 8),
          Text(
            package.subtitle,
            style: AppTextStyles.styles14w500.copyWith(
              color: AppColors.black.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '\$${package.price}',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                  height: 1,
                ),
              ),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  package.period,
                  style: AppTextStyles.styles14w500.copyWith(
                    color: AppColors.black.withOpacity(0.8),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                if (onPackageSelected != null) {
                  onPackageSelected!(package.title);
                }
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(
                  color:
                      isPrimary ? AppColors.primaryColor : AppColors.heavyGrey,
                  width: 1.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                package.buttonText,
                style: AppTextStyles.styles16w500.copyWith(
                  color: isPrimary ? AppColors.primaryColor : AppColors.black,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          ...package.features.map((feature) => _buildFeatureItem(feature)),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(PackageFeature feature) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          children: [
            Icon(
              feature.included ? Icons.check : Icons.close,
              color:
                  feature.included ? const Color(0xFF10b981) : AppColors.black,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                feature.text,
                style: AppTextStyles.styles14w500.copyWith(
                  color:
                      feature.included
                          ? AppColors.black
                          : AppColors.black.withOpacity(0.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
