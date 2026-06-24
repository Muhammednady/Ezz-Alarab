import 'dart:io';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/classes/form_field_config.dart';
import 'package:ezzalarab/core/classes/form_fields_manager.dart';
import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/business/vendor_profile.dart';
import 'package:ezzalarab/data/models/home_page/home/categories_list_model.dart';
import 'package:ezzalarab/data/models/home_page/home/states.dart';
import 'package:ezzalarab/logic/cubit/vendor_profile/vendor_profile_cubit.dart';
import 'package:ezzalarab/logic/cubit/vendor_profile/vendor_profile_state.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/widget/business_background.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/widget/category_picker_button.dart'
    show showCategoryPicker;
import 'package:ezzalarab/presentation/screens/Business/profile/widget/category_section.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/widget/image_source.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/widget/language_section.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/widget/phone_number_field.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/widget/profile_image.dart';
import 'package:ezzalarab/presentation/screens/Business/profile/widget/url_field.dart';
import 'package:ezzalarab/presentation/widgets/back_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toastification/toastification.dart';
import 'widget/custom_text_field.dart';

class EditBusinessProfileScreen extends StatefulWidget {
  const EditBusinessProfileScreen({super.key});

  @override
  State<EditBusinessProfileScreen> createState() =>
      _EditBusinessProfileScreenState();
}

class _EditBusinessProfileScreenState extends State<EditBusinessProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _formManager = FormFieldsManager();
  final _imagePicker = ImagePicker();

  // State
  List<States> _allStates = [];
  int? _selectedStateId;
  List<int> _selectedCategoryIds = [];
  List<Categorry> _allCategories = [];
  List<Items> _availableCategories = [];

  String _selectedLanguage = 'Arabic';
  String _selectedType = 'organization';
  File? _selectedImage;
  File? _selectedBackgroundImage;
  VendorData? _currentProfile;

  @override
  void dispose() {
    _formManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: _buildAppBar(),
      body: BlocConsumer<VendorProfileCubit, VendorProfileState>(
        listener: _handleBlocListener,
        builder: _buildBody,
      ),
      persistentFooterButtons: [_buildSaveButton()],
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.backgroundColor,
      leading: const AppBackButton(space: 8.0),
      elevation: 0,
    );
  }

  void _handleBlocListener(BuildContext context, VendorProfileState state) {
    if (state is VendorProfileUpdated) {
      _showSuccessToast();
      Navigator.pop(context, true);
    } else if (state is VendorProfileError) {
      _showErrorToast(state.message);
    } else if (state is VendorProfileLoaded && _currentProfile == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        _populateFields(state.profile.vendor);
        context.read<VendorProfileCubit>().getCategories();
        context.read<VendorProfileCubit>().getStates();
      });
    } else if (state is CategoriesLoaded) {
      _updateCategories(state.categories);
    } else if (state is CategoriesError) {
      _showErrorToast(state.message);
    } else if (state is StatesLoaded) {
      _updateStates(state.states);
    } else if (state is StatesError) {
      _showErrorToast(state.message);
    }
  }

  void _updateStates(List<States> states) {
    if (!mounted) return;

    setState(() {
      _allStates = states;
    });
  }

  Widget _buildBody(BuildContext context, VendorProfileState state) {
    if (state is VendorProfileLoading || _currentProfile == null) {
      return Center(child: CircularProgressIndicator());
    }

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_buildHeader(), Expanded(child: _buildFormContainer())],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20.0, 15.0, 20.0, 15.0),
      child: Text(
        translateLang(context, "edit_business_profile"),
        style: AppTextStyles.styles18w700.copyWith(
          fontFamily: AppTextStyles.ibmArabic,
        ),
      ),
    );
  }

  Widget _buildFormContainer() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24.0),
          topRight: Radius.circular(24.0),
        ),
        border: Border.all(color: AppColors.borderColor, width: 1.0),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            ProfileImageWidget(
              selectedImage: _selectedImage,
              currentImageUrl: _currentProfile?.logo,
              onTap: () => _handleImagePick(false),
            ),
            const SizedBox(height: 10),
            BusinessBackgroundWidget(
              selectedBackgroundImage: _selectedBackgroundImage,
              currentBackgroundUrl: _currentProfile?.background,
              onTap: () => _handleImagePick(true),
            ),
            const SizedBox(height: 20),
            ..._buildFormFields(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFormFields() {
    return [
      _buildTextField(
        ProfileFormConfig.businessName(context),
        _formManager.businessNameController,
      ),
      const SizedBox(height: 20),
      _buildTextField(
        ProfileFormConfig.email(context),
        _formManager.emailController,
      ),
      const SizedBox(height: 20),
      _buildTextField(
        ProfileFormConfig.description(context),
        _formManager.descriptionController,
        radius: 12,
      ),
      const SizedBox(height: 20),
      _buildTextField(
        ProfileFormConfig.address(context),
        _formManager.addressController,
      ),
      const SizedBox(height: 20),
      CategoriesSectionWidget(
        selectedCategoryIds: _selectedCategoryIds,
        availableCategories: _availableCategories,
        onTap: _showCategoryPicker,
      ),
      const SizedBox(height: 20),
      _buildStateDropdown(),
      const SizedBox(height: 20),
      PhoneNumberFieldWidget(
        label: translateLang(context, "phone_#"),
        controller: _formManager.phoneController,
        onChanged: (val) => _formManager.phoneNumber = val,
        isRequired: true,
      ),
      const SizedBox(height: 20),
      PhoneNumberFieldWidget(
        label: translateLang(context, "whats_number"),
        controller: _formManager.whatsappController,
        onChanged: (val) => _formManager.whatsappNumber = val,
        isRequired: true,
      ),
      const SizedBox(height: 20),
      _buildUrlField(
        ProfileUrlFieldsConfig.website(context),
        _formManager.websiteController,
      ),
      const SizedBox(height: 20),
      _buildUrlField(
        ProfileUrlFieldsConfig.facebook(context),
        _formManager.facebookController,
      ),
      const SizedBox(height: 20),
      _buildUrlField(
        ProfileUrlFieldsConfig.instagram(context),
        _formManager.instagramController,
      ),
      const SizedBox(height: 20),

      LanguageSectionWidget(
        selectedLanguage: _selectedType,
        title: "business_type",
        languages: const ['organization', 'personal'],
        onLanguageSelected: (type) => setState(() => _selectedType = type),
      ),
      const SizedBox(height: 20),

      if (_selectedType == 'personal') ...[
        LanguageSectionWidget(
          selectedLanguage: _selectedLanguage,
          languages: const ['Arabic', 'English'],
          onLanguageSelected:
              (lang) => setState(() => _selectedLanguage = lang),
          title: "language",
        ),
        const SizedBox(height: 20),
        _buildTextField(
          ProfileFormConfig.experience(context),
          _formManager.experienceController,
        ),
        const SizedBox(height: 20),
      ],
    ];
  }

  Widget _buildStateDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          translateLang(context, "state"),
          style: AppTextStyles.styles14w700.copyWith(
            color: AppColors.textColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderColor),
            borderRadius: BorderRadius.circular(50),
            color: AppColors.white,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              isExpanded: true,
              value: _selectedStateId,
              hint: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  translateLang(context, "select_state"),
                  style: AppTextStyles.styles14w700.copyWith(
                    color: AppColors.hintColor,
                  ),
                ),
              ),
              icon: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Icon(
                  Icons.arrow_drop_down,
                  color: AppColors.borderColor,
                ),
              ),
              items:
                  _allStates.map((state) {
                    return DropdownMenuItem<int>(
                      value: state.id,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          state.name ?? '',
                          style: AppTextStyles.styles14w500Label,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    );
                  }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedStateId = value;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    FormFieldConfig config,
    TextEditingController controller, {
    double radius = 50,
  }) {
    return CustomTextFieldWidget(
      label: translateLang(context, config.labelKey),
      controller: controller,
      hint: translateLang(context, config.hintKey),
      keyboardType: config.keyboardType,
      validator:
          config.validator != null
              ? (val) => config.validator!(context, val)
              : null,
      maxLines: config.maxLines,
      suffixIcon: config.suffixIcon,
      radius: radius,
    );
  }

  Widget _buildUrlField(
    UrlFieldConfig config,
    TextEditingController controller,
  ) {
    return UrlFieldWidget(
      label: translateLang(context, config.labelKey),
      controller: controller,
      hint: config.hint,
      validator:
          config.validator != null
              ? (val) => config.validator!(context, val)
              : null,
    );
  }

  Widget _buildSaveButton() {
    return BlocBuilder<VendorProfileCubit, VendorProfileState>(
      builder: (context, state) {
        final isUpdating = state is VendorProfileUpdating;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 10.0),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: isUpdating ? null : _handleSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                disabledBackgroundColor: AppColors.primaryColor.withOpacity(
                  0.7,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child:
                  isUpdating
                      ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                      : Text(
                        translateLang(context, "save"),
                        style: AppTextStyles.styles16w600.copyWith(
                          color: AppColors.white,
                        ),
                      ),
            ),
          ),
        );
      },
    );
  }

  void _populateFields(VendorData vendor) {
    if (!mounted) return;

    setState(() {
      _currentProfile = vendor;
      _formManager.populateFromVendor(vendor);

      if (vendor.categories != null && vendor.categories!.isNotEmpty) {
        _selectedCategoryIds = vendor.categories!.map((e) => e.id).toList();
      }

      if (vendor.state != null) {
        _selectedStateId = vendor.state!.id;
      }

      if (vendor.languages != null && vendor.languages!.isNotEmpty) {
        String lang = vendor.languages!.first;
        String type = vendor.serviceType!.toLowerCase();
        _selectedLanguage = lang;
        _selectedType = type;
      } else {
        _selectedLanguage = 'Arabic';
        _selectedType = 'organization';
      }
    });
  }

  void _updateCategories(List<Categorry> categories) {
    if (!mounted) return;

    setState(() {
      _allCategories = categories;
      _availableCategories.clear();
      for (var category in _allCategories) {
        _availableCategories.addAll(category.items ?? []);
      }
    });
  }

  void _showCategoryPicker() {
    showCategoryPicker(
      context: context,
      allCategories: _allCategories,
      selectedCategoryIds: _selectedCategoryIds,
      onCategoriesSelected: (ids) {
        if (!mounted) return;
        setState(() => _selectedCategoryIds = ids);
      },
    );
  }

  void _handleImagePick(bool isBackground) {
    showImageSourcePicker(
      context: context,
      showCameraOption: isBackground,
      onSourceSelected: (source) => _pickImage(source, isBackground),
    );
  }

  Future<void> _pickImage(ImageSource source, bool isBackground) async {
    try {
      final file = await _imagePicker.pickImage(
        source: source,
        maxWidth: isBackground ? 1920 : 1024,
        maxHeight: isBackground ? 1080 : 1024,
        imageQuality: 85,
      );
      if (file != null) {
        if (!mounted) return;

        setState(() {
          isBackground
              ? _selectedBackgroundImage = File(file.path)
              : _selectedImage = File(file.path);
        });
      }
    } catch (e) {
      _showErrorToast(translateLang(context, "error_selecting_image"));
    }
  }

  void _handleSave() {
    if (_selectedCategoryIds.isEmpty) {
      _showErrorToast(translateLang(context, "please_select_category"));
      return;
    }

    if (_selectedStateId == null) {
      _showErrorToast(translateLang(context, "please_select_state"));
      return;
    }

    if (!_formKey.currentState!.validate()) {
      _showErrorToast(translateLang(context, "please_fill_all_fields"));
      return;
    }

    try {
      final languageToSend =
          _selectedType == 'personal' ? _selectedLanguage : 'Arabic';

      final data = _formManager.toApiData(
        categoryIds: _selectedCategoryIds,
        language: languageToSend,
        stateId: _selectedStateId,
        serviceType: _selectedType,
      );

      context.read<VendorProfileCubit>().updateVendorProfile(
        data: data,
        logo: _selectedImage,
        background: _selectedBackgroundImage,
      );
    } catch (e) {
      _showErrorToast(e.toString());
    }
  }

  void _showSuccessToast() {
    showToast(
      context,
      title: translateLang(context, "success"),
      desc: translateLang(context, "profile_updated_successfully"),
      type: ToastificationType.success,
    );
  }

  void _showErrorToast(String message) {
    showToast(
      context,
      title: translateLang(context, "error"),
      desc: message,
      type: ToastificationType.error,
    );
  }
}
