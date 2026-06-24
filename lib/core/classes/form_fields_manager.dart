import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

class FormFieldsManager {
  // Controllers
  final businessNameController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();
  final whatsappController = TextEditingController();
  final websiteController = TextEditingController();
  final facebookController = TextEditingController();
  final instagramController = TextEditingController();
  final experienceController = TextEditingController();
  final descriptionController = TextEditingController();
  final emailController = TextEditingController();

  // Phone Numbers
  PhoneNumber? phoneNumber;
  PhoneNumber? whatsappNumber;
  Map<String, dynamic> data = {};

  // Dispose all controllers
  void dispose() {
    businessNameController.dispose();
    addressController.dispose();
    phoneController.dispose();
    whatsappController.dispose();
    websiteController.dispose();
    facebookController.dispose();
    instagramController.dispose();
    experienceController.dispose();
    descriptionController.dispose();
    emailController.dispose();
  }

  // Populate controllers from vendor data
  void populateFromVendor(dynamic vendor) {
    businessNameController.text = vendor.businessName ?? '';
    addressController.text = vendor.businessLocationAddress ?? '';
    phoneController.text = vendor.phoneNumber ?? '';
    whatsappController.text = vendor.whatsappPhoneNumber ?? '';
    websiteController.text = vendor.website?.replaceFirst('https://', '') ?? '';
    facebookController.text =
        vendor.facebook?.replaceFirst('https://', '') ?? '';
    instagramController.text =
        vendor.instagram?.replaceFirst('https://', '') ?? '';
    experienceController.text = vendor.yearsOfExperience?.toString() ?? '';
    descriptionController.text = vendor.description ?? '';
    emailController.text = vendor.emailAddress ?? '';
  }

  Map<String, dynamic> toApiData({
    required List<int> categoryIds,
    required String language,
    int? stateId,
    required String serviceType,
  }) {
    Map<String, dynamic> data = {
      'business_name': businessNameController.text,
      'description': descriptionController.text,
      'business_location_address': addressController.text,
      'phone_number': phoneNumber?.phoneNumber ?? phoneController.text,
      'whatsapp_phone_number':
          whatsappNumber?.phoneNumber ?? whatsappController.text,
      'website':
          websiteController.text.isNotEmpty
              ? 'https://${websiteController.text}'
              : null,
      'facebook':
          facebookController.text.isNotEmpty
              ? 'https://${facebookController.text}'
              : null,
      'instagram':
          instagramController.text.isNotEmpty
              ? 'https://${instagramController.text}'
              : null,
      'years_of_experience':
          experienceController.text.isNotEmpty
              ? int.tryParse(experienceController.text)
              : null,
      'email_address': emailController.text,
      'state_id': stateId,
      'service_type': serviceType.toLowerCase(),
      'languages[0]': language.toLowerCase(),
    };

    // Add categories as a map
    Map<String, int> categoriesMap = {};
    for (int i = 0; i < categoryIds.length; i++) {
      categoriesMap[i.toString()] = categoryIds[i];
    }
    data['categories'] = categoriesMap;

    return data;
  }
}
