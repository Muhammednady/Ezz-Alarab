import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/material.dart';

class PackageModel {
  final String title;
  final String subtitle;
  final String price;
  final String period;
  final String buttonText;
  final List<PackageFeature> features;

  PackageModel({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.period,
    required this.buttonText,
    required this.features,
  });
}

class PackageFeature {
  final String text;
  final bool included;

  PackageFeature({required this.text, required this.included});
}

// قائمة الباكدجات
class PackagesList {
  static List<PackageModel> getPackages(BuildContext context) {
    return [
      PackageModel(
        title: translateLang(context, "package_freebie"),
        subtitle: translateLang(context, "package_freebie_subtitle"),
        price: '50',
        period: translateLang(context, "per_month"),
        buttonText: translateLang(context, "get_free_trial"),
        features: [
          PackageFeature(
            text: translateLang(context, "feature_graphics"),
            included: true,
          ),
          PackageFeature(
            text: translateLang(context, "feature_stock_images"),
            included: true,
          ),
          PackageFeature(
            text: translateLang(context, "feature_custom_icons"),
            included: false,
          ),
          PackageFeature(
            text: translateLang(context, "feature_unlimited_sharing"),
            included: false,
          ),
        ],
      ),
      PackageModel(
        title: translateLang(context, "package_premium"),
        subtitle: translateLang(context, "package_premium_subtitle"),
        price: '100',
        period: translateLang(context, "per_month"),
        buttonText: translateLang(context, "get_free_trial"),
        features: [
          PackageFeature(
            text: translateLang(context, "feature_graphics"),
            included: true,
          ),
          PackageFeature(
            text: translateLang(context, "feature_stock_images"),
            included: true,
          ),
          PackageFeature(
            text: translateLang(context, "feature_custom_icons"),
            included: true,
          ),
          PackageFeature(
            text: translateLang(context, "feature_unlimited_sharing"),
            included: false,
          ),
        ],
      ),
      PackageModel(
        title: translateLang(context, "package_enterprise"),
        subtitle: translateLang(context, "package_enterprise_subtitle"),
        price: '180',
        period: translateLang(context, "per_month"),
        buttonText: translateLang(context, "get_free_trial"),
        features: [
          PackageFeature(
            text: translateLang(context, "feature_graphics"),
            included: true,
          ),
          PackageFeature(
            text: translateLang(context, "feature_stock_images"),
            included: true,
          ),
          PackageFeature(
            text: translateLang(context, "feature_custom_icons"),
            included: true,
          ),
          PackageFeature(
            text: translateLang(context, "feature_unlimited_sharing"),
            included: true,
          ),
        ],
      ),
    ];
  }
}
