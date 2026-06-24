import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/core/classes/dependency_injection.dart';
import 'package:ezzalarab/core/classes/validations.dart';
import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/logic/cubit/list_business/list_business_cubit.dart';
import 'package:ezzalarab/logic/cubit/switch_business/switch_business_cubit.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import 'package:ezzalarab/presentation/widgets/custom_drop_down_btn.dart';
import 'package:ezzalarab/presentation/widgets/multi_choice_widget.dart';
import 'package:ezzalarab/presentation/widgets/phone_number_widget.dart';
import 'package:ezzalarab/presentation/widgets/shimmer_loader.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:toastification/toastification.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/text_styles.dart';
import '../../../core/functions/translate.dart';
import '../../widgets/custom_elevated_btn.dart';
import 'package:flutter/material.dart';

class ListBusinessScreen extends StatefulWidget {
  const ListBusinessScreen({super.key});

  @override
  State<ListBusinessScreen> createState() => _ListBusinessScreenState();
}

class _ListBusinessScreenState extends State<ListBusinessScreen> {
  final _bussNameCtr = TextEditingController();
  final _bussAddCtr = TextEditingController();
  final _phoneNumCtr = TextEditingController();
  final _yrsExpCntroller = TextEditingController();
  final _whatsNumberCtr = TextEditingController();
  final _emailCtr = TextEditingController();
  final _facebookCntroller = TextEditingController();
  final _instaCntroller = TextEditingController();
  final _descController = TextEditingController();
  final _webSite = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // استبدال StepProgressController بمتغير بسيط
  int _currentStep = 0;
  final int _totalSteps = 3;

  String businessType = '';

  @override
  void dispose() {
    _bussNameCtr.dispose();
    _bussAddCtr.dispose();
    _phoneNumCtr.dispose();
    _whatsNumberCtr.dispose();
    _emailCtr.dispose();
    _facebookCntroller.clear();
    _instaCntroller.clear();
    _descController.dispose();
    _webSite.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        businessType = ModalRoute.settingsOf(context)!.arguments as String;
      });
      context.read<ListBusinessCubit>().getCategories();
      context.read<ListBusinessCubit>().getStates();
      context.read<ListBusinessCubit>().getLanguages();
    });
  }

  // دالة للانتقال للخطوة التالية
  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() {
        _currentStep++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ListBusinessCubit>();
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      persistentFooterButtons: [
        BlocConsumer<ListBusinessCubit, ListBusinessState>(
          listener: (context, state) {
            if (state is SendBusinessSuccessState) {
              if (state.finalStep == true) {
                // ✅ استخدم == true بدل if فقط
                showToast(
                  context,
                  title: "",
                  desc: translateLang(context, "bus_data_sent_success"),
                  type: ToastificationType.success,
                );
                _showSuccessSheet(context, state.vendorId!);
              } else {
                _nextStep();
              }
            }
            if (state is SendBusinessFailureState) {
              showToast(
                context,
                title: "",
                desc: state.error,
                type: ToastificationType.error,
              );
            }
          },
          builder: (ccontext, state) {
            if (state is SendBusinessLoadingState) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              );
            }
            return CustomElevatedButton(
              fun: () {
                _moveToNext(cubit, state);
                print("object");
              },
              radius: 30.0,
              background: AppColors.primaryColor,
              text: translateLang(context, "next"),
            );
          },
        ),
      ],
      appBar: FixedLeadingAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15.0),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  translateLang(context, "list_bussiness"),
                  style: AppTextStyles.styles18w700.copyWith(
                    fontFamily: AppTextStyles.ibmArabic,
                  ),
                ),
                const SizedBox(height: 10.0),
                Text(
                  translateLang(context, "data_to_fill"),
                  style: AppTextStyles.styles16w400,
                ),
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
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15.0,
                  vertical: 10.0,
                ),
                child: Column(
                  spacing: 15.0,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Step Progress Indicator الجديد
                    _buildStepProgressIndicator(),

                    const SizedBox(height: 10.0),
                    Text(
                      translateLang(context, nodesTitles[_currentStep]),
                      style: AppTextStyles.styles18w700.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(child: _changeStepWidget()),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget جديد لعرض Step Progress Indicator
  Widget _buildStepProgressIndicator() {
    final stepTitles = [
      translateLang(context, "basic_bus"),
      translateLang(context, "contact_dets"),
      translateLang(context, "social_media"),
    ];

    return Column(
      children: [
        // Progress Bar
        StepProgressIndicator(
          totalSteps: _totalSteps,
          currentStep: _currentStep + 1,
          size: 6,
          padding: 0,
          selectedColor: AppColors.primaryColor,
          unselectedColor: AppColors.borderColor.withOpacity(0.3),
          roundedEdges: Radius.circular(10),
        ),

        const SizedBox(height: 12),

        // Step Titles
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(_totalSteps, (index) {
            final isActive = index <= _currentStep;
            return Expanded(
              child: Column(
                children: [
                  // Step Circle
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          isActive
                              ? AppColors.primaryColor
                              : AppColors.borderColor.withOpacity(0.3),
                      border: Border.all(
                        color:
                            isActive
                                ? AppColors.primaryColor
                                : AppColors.borderColor,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: AppTextStyles.styles14w700.copyWith(
                          color:
                              isActive ? AppColors.white : AppColors.hintColor,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Step Title
                  Text(
                    stepTitles[index],
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.styles12w500.copyWith(
                      color:
                          isActive
                              ? AppColors.primaryColor
                              : AppColors.hintColor,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }

  final List<String> nodesTitles = [
    "basic_bus",
    "contact_dets",
    "social_media_links",
  ];

  void _moveToNext(ListBusinessCubit cubit, ListBusinessState state) {
    if (_currentStep != 2) {
      if (!_formKey.currentState!.validate()) return;
    }

    if (_currentStep == 0) {
      _addBusiness1stStep(cubit, state);
    } else if (_currentStep == 1) {
      _addBusiness2ndStep(cubit, state);
    } else if (_currentStep == 2) {
      _submitBusiness(cubit, state);
    }
  }

  Widget _changeStepWidget() {
    switch (_currentStep) {
      case 0:
        return Form(key: _formKey, child: _basicBusiness());
      case 1:
        return Form(key: _formKey, child: _contactDetails());
      case 2:
        return _socialMedia(); // 🚀 NO FORM = NO VALIDATION
      default:
        return Form(key: _formKey, child: _basicBusiness());
    }
  }

  Widget _basicBusiness() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10.0),
          Text(
            translateLang(context, "buss_name"),
            style: AppTextStyles.styles18w700.copyWith(
              fontFamily: AppTextStyles.ibmArabic,
            ),
          ),
          const SizedBox(height: 10.0),
          TextFormField(
            controller: _bussNameCtr,
            textDirection: TextDirection.ltr,
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.name],
            style: AppTextStyles.styles14w500Label,
            validator:
                (value) => Validations.validateText(
                  value: value,
                  text: translateLang(context, "field_required"),
                ),
            decoration: InputDecoration(
              hintText: 'Ex: Ezz ElArab',
              hintStyle: AppTextStyles.styles14w500,
              suffix: Icon(
                CupertinoIcons.question_circle,
                color: AppColors.borderColor,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10.0,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50.0),
                borderSide: BorderSide(
                  color: AppColors.borderColor,
                  width: 1.0,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50.0),
                borderSide: BorderSide(
                  color: AppColors.borderColor,
                  width: 1.0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 15.0),

          // Business Background
          Text(
            translateLang(context, "buss_background"),
            style: AppTextStyles.styles18w700.copyWith(
              fontFamily: AppTextStyles.ibmArabic,
            ),
          ),
          const SizedBox(height: 10.0),
          InkWell(
            onTap: () {
              context.read<ListBusinessCubit>().chooseBusinessBackground();
            },
            child: Container(
              height: 143.0,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(width: 1.0, color: Color(0xFFD0D5DD)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(height: 24.0, width: 24.0, AppImages.upload),
                  const SizedBox(height: 10.0),
                  BlocBuilder<ListBusinessCubit, ListBusinessState>(
                    builder: (context, state) {
                      return state.businessBackground == null
                          ? Text(
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            translateLang(context, "buss_image_desc"),
                            style: AppTextStyles.styles14w300,
                          )
                          : Text(
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            state.businessBackground!.path.split("/").last,
                            style: AppTextStyles.styles15w600.copyWith(
                              color: AppColors.primaryColor,
                            ),
                          );
                    },
                  ),
                ],
              ),
            ),
          ),

          // Business Image
          const SizedBox(height: 15.0),
          Text(
            translateLang(context, "buss_image"),
            style: AppTextStyles.styles18w700.copyWith(
              fontFamily: AppTextStyles.ibmArabic,
            ),
          ),
          const SizedBox(height: 10.0),
          InkWell(
            onTap: () {
              context.read<ListBusinessCubit>().chooseBusinessImage();
            },
            child: Container(
              height: 143.0,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(width: 1.0, color: Color(0xFFD0D5DD)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(height: 24.0, width: 24.0, AppImages.upload),
                  const SizedBox(height: 10.0),
                  BlocBuilder<ListBusinessCubit, ListBusinessState>(
                    builder: (context, state) {
                      return state.businessImage == null
                          ? Text(
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            translateLang(context, "buss_image_desc"),
                            style: AppTextStyles.styles14w300,
                          )
                          : Text(
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            state.businessImage!.path.split("/").last,
                            style: AppTextStyles.styles15w600.copyWith(
                              color: AppColors.primaryColor,
                            ),
                          );
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 15.0),
          Text(
            translateLang(context, "category"),
            style: AppTextStyles.styles18w700.copyWith(
              fontFamily: AppTextStyles.ibmArabic,
            ),
          ),
          const SizedBox(height: 10.0),
          BlocBuilder<ListBusinessCubit, ListBusinessState>(
            builder: (context, state) {
              if (state.isCategoriesLoading) {
                return buildShimmerLoader(
                  context,
                  width: double.infinity,
                  height: 48.0,
                  radius: 16.0,
                );
              }
              return state.categories.isEmpty
                  ? Text(
                    translateLang(context, "no_categories_yet"),
                    style: AppTextStyles.styles16w600,
                  )
                  : InlineMultiSelectDropdown(
                    items:
                        state.categories
                            .map((category) => category.name!)
                            .toList(),
                    selectedItems: state.categoriesSelected,
                    onSelectionChanged: (newSelection) {
                      context
                          .read<ListBusinessCubit>()
                          .changeSelectedCategories(newSelection);
                    },
                    hint: translateLang(context, 'choose_categories'),
                  );
            },
          ),

          const SizedBox(height: 15.0),

          // Show Language only if personal
          if (businessType == 'personal') ...[
            Text(
              translateLang(context, "language"),
              style: AppTextStyles.styles18w700.copyWith(
                fontFamily: AppTextStyles.ibmArabic,
              ),
            ),
            const SizedBox(height: 10.0),
            BlocBuilder<ListBusinessCubit, ListBusinessState>(
              builder: (context, state) {
                if (state.isLanguagesLoading) {
                  return buildShimmerLoader(
                    context,
                    width: double.infinity,
                    height: 48.0,
                    radius: 16.0,
                  );
                }
                return state.languages.isEmpty
                    ? Text(
                      translateLang(context, "no_languages_yet"),
                      style: AppTextStyles.styles16w600,
                    )
                    : InlineMultiSelectDropdown(
                      items: state.languages,
                      selectedItems: state.languagesSelected,
                      onSelectionChanged: (newSelection) {
                        context
                            .read<ListBusinessCubit>()
                            .changeSelectedLanguages(newSelection);
                      },
                      hint: translateLang(context, 'choose_languages'),
                    );
              },
            ),
            const SizedBox(height: 15.0),
          ],

          Text(
            translateLang(context, "des"),
            style: AppTextStyles.styles18w700.copyWith(
              fontFamily: AppTextStyles.ibmArabic,
            ),
          ),
          const SizedBox(height: 10.0),
          TextFormField(
            controller: _descController,
            minLines: 5,
            maxLines: 5,
            textInputAction: TextInputAction.done,
            textDirection: TextDirection.ltr,
            keyboardType: TextInputType.name,
            autofillHints: const [AutofillHints.name],
            style: AppTextStyles.styles14w500Label,
            validator:
                (value) => Validations.validateText(
                  value: value,
                  text: translateLang(context, "field_required"),
                ),
            decoration: InputDecoration(
              hintText: translateLang(context, "business_description"),
              hintStyle: AppTextStyles.styles14w500,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14.0,
                vertical: 10.0,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
                borderSide: BorderSide(
                  color: AppColors.borderColor,
                  width: 1.0,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
                borderSide: BorderSide(
                  color: AppColors.borderColor,
                  width: 1.0,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15.0),

          // Show Years of Experience only if personal
          if (businessType == "personal") ...[
            Text(
              translateLang(context, "yrs_experience"),
              style: AppTextStyles.styles18w700.copyWith(
                fontFamily: AppTextStyles.ibmArabic,
              ),
            ),
            const SizedBox(height: 10.0),
            TextFormField(
              controller: _yrsExpCntroller,
              textDirection: TextDirection.ltr,
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.numberWithOptions(decimal: false),
              autofillHints: const [AutofillHints.telephoneNumber],
              style: AppTextStyles.styles14w500Label,
              validator:
                  (value) => Validations.validateText(
                    value: value,
                    text: translateLang(context, "field_required"),
                  ),
              decoration: InputDecoration(
                hintText: translateLang(context, "yrs_experience"),
                hintStyle: AppTextStyles.styles14w500,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14.0,
                  vertical: 10.0,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: BorderSide(
                    color: AppColors.borderColor,
                    width: 1.0,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: BorderSide(
                    color: AppColors.borderColor,
                    width: 1.0,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 20.0),
        ],
      ),
    );
  }

  Widget _contactDetails() {
    return ListView(
      physics: BouncingScrollPhysics(),
      children: [
        Text(
          translateLang(context, "phone_#"),
          style: AppTextStyles.styles14w700,
        ),
        const SizedBox(height: 10.0),
        PhoneFormWidget(phonecntroller: _phoneNumCtr),
        const SizedBox(height: 15.0),
        Text(
          translateLang(context, "whats_number"),
          style: AppTextStyles.styles14w700,
        ),
        const SizedBox(height: 10.0),
        PhoneFormWidget(phonecntroller: _whatsNumberCtr),
        const SizedBox(height: 15.0),
        Text(
          translateLang(context, "email"),
          style: AppTextStyles.styles14w700,
        ),
        const SizedBox(height: 10.0),
        TextFormField(
          controller: _emailCtr,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.email],
          style: AppTextStyles.styles14w500Label,
          validator: (value) => Validations.validateEmail(context, value),
          decoration: InputDecoration(
            hintText: 'linda@framcreative.com',
            hintStyle: AppTextStyles.styles14w500,
            suffix: Icon(
              CupertinoIcons.question_circle,
              color: AppColors.borderColor,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14.0,
              vertical: 10.0,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50.0),
              borderSide: BorderSide(color: AppColors.borderColor, width: 1.0),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50.0),
              borderSide: BorderSide(color: AppColors.borderColor, width: 1.0),
            ),
          ),
        ),
        const SizedBox(height: 15.0),
        Text(
          translateLang(context, "buss_add"),
          style: AppTextStyles.styles14w700,
        ),
        const SizedBox(height: 10.0),
        TextFormField(
          controller: _bussAddCtr,
          textInputAction: TextInputAction.done,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          style: AppTextStyles.styles14w500Label,
          validator:
              (value) => Validations.validateText(
                value: value,
                text: translateLang(context, "error_message"),
              ),
          decoration: InputDecoration(
            hintText: '80760 Oswaldo Cliffs',
            hintStyle: AppTextStyles.styles14w500,
            suffix: Icon(CupertinoIcons.compass, color: AppColors.borderColor),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14.0,
              vertical: 10.0,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50.0),
              borderSide: BorderSide(color: AppColors.borderColor, width: 1.0),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50.0),
              borderSide: BorderSide(color: AppColors.borderColor, width: 1.0),
            ),
          ),
        ),
        const SizedBox(height: 15.0),
        Text(
          translateLang(context, "service_area"),
          style: AppTextStyles.styles14w700,
        ),
        const SizedBox(height: 10.0),
        BlocBuilder<ListBusinessCubit, ListBusinessState>(
          builder: (context, state) {
            if (state.isAreasLoading) {
              return buildShimmerLoader(
                context,
                width: double.infinity,
                height: 48.0,
                radius: 16.0,
              );
            }
            return state.areas.isEmpty
                ? Text("No Areas yet !!!", style: AppTextStyles.styles16w600)
                : DropDownBtnWidget(
                  value: state.area ?? 'Choose area',
                  items:
                      state.areas
                          .map(
                            (state) => DropdownMenuItem(
                              value: state.name,
                              child: Text(
                                state.name!,
                                style: AppTextStyles.styles14w500Label,
                              ),
                            ),
                          )
                          .toList(),
                  onChanged: (value) {
                    context.read<ListBusinessCubit>().changeArea(value);
                  },
                );
          },
        ),
      ],
    );
  }

  Widget _socialMedia() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10.0),
          Text(
            translateLang(context, "website"),
            style: AppTextStyles.styles14w700,
          ),
          const SizedBox(height: 10.0),

          WebsiteFormWidget(
            controller: _webSite,
            hint: 'www.Website.com',
            errorText: "website_required",
          ),
          const SizedBox(height: 15.0),
          Text(
            translateLang(context, "facebook"),
            style: AppTextStyles.styles14w700,
          ),
          const SizedBox(height: 10.0),
          WebsiteFormWidget(
            controller: _facebookCntroller,
            hint: 'WWW.facebook.com',
            errorText: "facebook_required",
          ),
          const SizedBox(height: 15.0),
          Text(
            translateLang(context, "instagram"),
            style: AppTextStyles.styles14w700,
          ),
          const SizedBox(height: 10.0),
          WebsiteFormWidget(
            controller: _instaCntroller,
            hint: 'WWW.instagram.com',
            errorText: "instagram_required",
          ),
          const SizedBox(height: 15.0),
          Container(
            width: double.infinity,
            height: 94.0,
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    spacing: 10.0,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        translateLang(context, "suggest_building_website"),
                        style: AppTextStyles.styles16w700.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        translateLang(context, "suggest_building_website_dsc"),
                        style: AppTextStyles.styles12w500.copyWith(
                          fontWeight: FontWeight.w400,
                          color: AppColors.heavyGrey,
                        ),
                      ),
                    ],
                  ),
                ),
                BlocBuilder<ListBusinessCubit, ListBusinessState>(
                  builder: (context, state) {
                    return Switch(
                      activeColor: const Color(0xFF0D9488),
                      thumbColor: WidgetStatePropertyAll(AppColors.white),
                      inactiveThumbColor: AppColors.borderColor,
                      inactiveTrackColor: AppColors.borderColor,
                      trackOutlineColor: WidgetStatePropertyAll(
                        AppColors.borderColor,
                      ),
                      value: state.switchValue,
                      onChanged: (value) {
                        context.read<ListBusinessCubit>().switchWebsiteValue(
                          value,
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _addBusiness1stStep(
    ListBusinessCubit cubit,
    ListBusinessState state,
  ) async {
    Map<String, dynamic> data = {};
    if (state.businessImage == null) {
      showToast(
        context,
        title: "",
        desc: translateLang(context, "plz_choose_businss_image"),
        type: ToastificationType.warning,
      );
      return;
    }
    if (businessType == "personal") {
      if (state.categories.isEmpty) {
        showToast(
          context,
          title: "",
          desc: translateLang(context, "no_categories_yet"),
          type: ToastificationType.warning,
        );
        return;
      }
      if (state.languages.isEmpty) {
        showToast(
          context,
          title: "",
          desc: translateLang(context, "no_languages_yet"),
          type: ToastificationType.warning,
        );
        return;
      }

      if (state.categoriesSelected.isEmpty) {
        showToast(
          context,
          title: "",
          desc: translateLang(context, "plz_choose_category"),
          type: ToastificationType.warning,
        );
        return;
      }

      if (state.languagesSelected.isEmpty) {
        showToast(
          context,
          title: "",
          desc: translateLang(context, "plz_choose_language"),
          type: ToastificationType.warning,
        );
        return;
      }

      data = {
        "business_name": _bussNameCtr.text,
        "description": _descController.text,
        "service_type": businessType,
        "years_of_experience": _yrsExpCntroller.text,
      };

      for (int i = 0; i < state.categoriesSelected.length; i++) {
        data["categories[$i]"] =
            state.categories
                .firstWhere(
                  (item) =>
                      item.name!.toLowerCase() ==
                      state.categoriesSelected[i].toLowerCase(),
                )
                .id;
      }
      for (int i = 0; i < state.languagesSelected.length; i++) {
        data["languages[$i]"] = state.languagesSelected[i];
      }
    } else {
      if (state.categories.isEmpty) {
        showToast(
          context,
          title: "",
          desc: translateLang(context, "no_categories_yet"),
          type: ToastificationType.warning,
        );
        return;
      }
      if (state.categoriesSelected.isEmpty) {
        showToast(
          context,
          title: "",
          desc: translateLang(context, "plz_choose_category"),
          type: ToastificationType.warning,
        );
        return;
      }

      data = {
        "business_name": _bussNameCtr.text,
        "description": _descController.text,
        "service_type": businessType,
      };

      for (int i = 0; i < state.categoriesSelected.length; i++) {
        data["categories[$i]"] =
            state.categories
                .firstWhere(
                  (item) =>
                      item.name!.toLowerCase() ==
                      state.categoriesSelected[i].toLowerCase(),
                )
                .id;
      }
    }
    FormData formData = FormData.fromMap(data);
    formData.files.add(
      MapEntry(
        "logo",
        await MultipartFile.fromFile(
          state.businessImage!.path,
          filename: state.businessImage!.path.split('/').last,
        ),
      ),
    );

    formData.files.add(
      MapEntry(
        "background",
        await MultipartFile.fromFile(
          state.businessBackground!.path,
          filename: state.businessBackground!.path.split('/').last,
        ),
      ),
    );
    log("======================================================");
    log(data.toString());

    cubit.addBusinessFirstStep(formData);
  }

  void _addBusiness2ndStep(ListBusinessCubit cubit, ListBusinessState state) {
    if (state.area == null) {
      showToast(
        context,
        title: "",
        desc: translateLang(context, "plz_choose_area"),
        type: ToastificationType.warning,
      );
      return;
    }
    final Map data = {
      "phone_number": _phoneNumCtr.text.trim(),
      "whatsapp_number": _whatsNumberCtr.text.trim(),
      "email_address": _emailCtr.text,
      "business_address": _bussAddCtr.text,
      // these 2 fields will be removed on update
      "whatsapp_phone_number": _phoneNumCtr.text.trim(),
      "business_location_address": _bussAddCtr.text,
      "state_id":
          state.areas
              .firstWhere(
                (item) =>
                    item.name!.trim().toLowerCase() ==
                    state.area!.toLowerCase(),
              )
              .id,
    };
    cubit.addBusinessSecondStep(data);
  }

  Future<void> _submitBusiness(
    ListBusinessCubit cubit,
    ListBusinessState state,
  ) async {
    final Map<String, dynamic> data = {
      "phone_number": _phoneNumCtr.text.trim(),
      "whatsapp_phone_number": _whatsNumberCtr.text.trim(),
      "email_address": _emailCtr.text,
      "business_location_address": _bussAddCtr.text,
      "state_id":
          state.areas
              .firstWhere(
                (item) =>
                    item.name!.trim().toLowerCase() ==
                    state.area!.toLowerCase(),
              )
              .id,
      "business_name": _bussNameCtr.text,
      "description": _descController.text,
      "instagram":
          _instaCntroller.text.isNotEmpty
              ? "https://${_instaCntroller.text}/"
              : "",
      "facebook":
          _facebookCntroller.text.isNotEmpty
              ? "https://${_facebookCntroller.text}/"
              : "",
      "website": _webSite.text.isNotEmpty ? "https://${_webSite.text}/" : "",
      "need_website": state.switchValue ? 1 : 0,
      "service_type": businessType,
    };
    for (int i = 0; i < state.categoriesSelected.length; i++) {
      data["categories[$i]"] =
          state.categories
              .firstWhere(
                (item) =>
                    item.name!.toLowerCase() ==
                    state.categoriesSelected[i].toLowerCase(),
              )
              .id;
    }
    //add these if business type is personal
    if (businessType == "personal") {
      data["years_of_experience"] = _yrsExpCntroller.text;

      for (int i = 0; i < state.languagesSelected.length; i++) {
        data["languages[$i]"] = state.languagesSelected[i];
      }
    }

    log(data.toString());
    FormData formData = FormData.fromMap(data);
    formData.files.add(
      MapEntry(
        "logo",
        await MultipartFile.fromFile(
          state.businessImage!.path,
          filename: state.businessImage!.path.split('/').last,
        ),
      ),
    );

    formData.files.add(
      MapEntry(
        "background",
        await MultipartFile.fromFile(
          state.businessBackground!.path,
          filename: state.businessBackground!.path.split('/').last,
        ),
      ),
    );

    cubit.submitBusiness(formData);
  }

  void _showSuccessSheet(context, int vendorId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      constraints: const BoxConstraints(maxHeight: 345),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 14.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 10.0,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: 4.0,
                  width: 36.0,
                  margin: const EdgeInsets.symmetric(vertical: 20.0),
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(2.0),
                  ),
                ),
                Row(
                  children: [
                    const SizedBox(width: 20.0),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: SvgPicture.asset(AppImages.close),
                    ),
                    const Spacer(),
                  ],
                ),
                SvgPicture.asset(AppImages.available),
                Text(
                  translateLang(context, "congrat"),
                  softWrap: true,
                  textWidthBasis: TextWidthBasis.parent,
                  style: AppTextStyles.styles18w500,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Text(
                    textAlign: TextAlign.center,
                    translateLang(context, "business_submitted"),
                    style: AppTextStyles.styles14w400.copyWith(
                      color: const Color(0xFF667085),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomElevatedButton(
                        fun: () {
                          Navigator.pop(context);
                        },
                        height: 50.0,
                        background: Color(0xFFF3F4F6),
                        foreground: AppColors.black,
                        text: translateLang(context, "cancel"),
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    Expanded(
                      child: CustomElevatedButton(
                        fun: () {
                          _showSwitchBusiness(context, vendorId);
                        },
                        height: 50.0,
                        background: AppColors.primaryColor,
                        text: translateLang(context, "confirm"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSwitchBusiness(context, int vendorId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      constraints: const BoxConstraints(maxHeight: 400),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        int BusinessId = vendorId;
        return StatefulBuilder(
          builder: (context, setState) {
            return BlocProvider(
              create:
                  (context) =>
                      locator<SwitchBusinessCubit>()..getVendorBusinesses(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 16.0,
                ),
                child: Column(
                  spacing: 10.0,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 4.0,
                      width: 36.0,
                      margin: const EdgeInsets.symmetric(vertical: 20.0),
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(2.0),
                      ),
                    ),
                    BlocConsumer<SwitchBusinessCubit, SwitchBusinessState>(
                      // ✅ استخدم listenWhen
                      listenWhen: (previous, current) {
                        log("🔄 Previous State: ${previous.runtimeType}");
                        log("🔄 Current State: ${current.runtimeType}");
                        return current is SwitchBusinessSuccessState;
                      },
                      listener: (context, state) {
                        if (state is SwitchBusinessSuccessState) {
                          log("✅ Switch Success: ${state.message}");
                          showToast(
                            context,
                            title: "",
                            desc: state.message,
                            type: ToastificationType.success,
                          );
                        }
                      },
                      // ✅ استخدم buildWhen
                      buildWhen: (previous, current) {
                        log("🏗️ Previous State: ${previous.runtimeType}");
                        log("🏗️ Current State: ${current.runtimeType}");
                        return current is GetVendorBusinessesLoadingState ||
                            current is GetVendorBusinessesSuccessState ||
                            current is GetVendorBusinessesFailureState;
                      },
                      builder: (context, state) {
                        log("🎨 Building with state: ${state.runtimeType}");

                        if (state is GetVendorBusinessesLoadingState) {
                          return Expanded(
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          );
                        }

                        if (state is GetVendorBusinessesSuccessState) {
                          log(
                            "✅ Building Success State with ${state.businessess.length} businesses",
                          );

                          if (state.businessess.isEmpty) {
                            return Expanded(
                              child: Center(
                                child: Text(
                                  "No businesses found",
                                  style: AppTextStyles.styles16w600,
                                ),
                              ),
                            );
                          }

                          return Expanded(
                            child: Container(
                              color: Color(0xFFF2F7FD),
                              child: ListView.separated(
                                itemCount: state.businessess.length,
                                itemBuilder: (context, index) {
                                  final business = state.businessess[index];
                                  log(
                                    "🏢 Business $index: ${business.businessName}",
                                  );

                                  return InkWell(
                                    onTap: () {
                                      context
                                          .read<SwitchBusinessCubit>()
                                          .switchBusiness(business.id!);
                                      setState(() {
                                        BusinessId = business.id!;
                                      });
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      height: 70,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 13.0,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFF2F7FD),
                                        borderRadius: BorderRadius.circular(
                                          5.0,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0,
                                            ),
                                            child: Container(
                                              padding: const EdgeInsets.all(
                                                10.0,
                                              ),
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  width: 1.0,
                                                  color: AppColors.lightGrey,
                                                ),
                                              ),
                                              child: SvgPicture.asset(
                                                "assets/test/ISO.svg",
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              business.businessName ??
                                                  "No Name",
                                              style: AppTextStyles.styles15w600
                                                  .copyWith(
                                                    color: AppColors.black,
                                                  ),
                                            ),
                                          ),
                                          business.id == BusinessId
                                              ? Container(
                                                height: 20.0,
                                                width: 20.0,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                    color:
                                                        AppColors.primaryColor,
                                                    width: 2.0,
                                                  ),
                                                ),
                                                padding: const EdgeInsets.all(
                                                  3.0,
                                                ),
                                                child: CircleAvatar(
                                                  radius: 3.0,
                                                  backgroundColor:
                                                      AppColors.primaryColor,
                                                ),
                                              )
                                              : SizedBox.shrink(),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                separatorBuilder:
                                    (context, index) => Divider(
                                      indent: 10.0,
                                      endIndent: 10.0,
                                      thickness: 1,
                                      color: AppColors.lightGrey,
                                    ),
                              ),
                            ),
                          );
                        }

                        if (state is GetVendorBusinessesFailureState) {
                          log("❌ Failure State: ${state.error}");
                          return Expanded(
                            child: Center(
                              child: Text(
                                state.error,
                                style: AppTextStyles.styles16w600.copyWith(
                                  color: Colors.red,
                                ),
                              ),
                            ),
                          );
                        }

                        // Default fallback
                        return SizedBox.shrink();
                      },
                    ),
                    const SizedBox(height: 10.0),
                    CustomElevatedButton(
                      fun: () {
                        Navigator.of(context).pushReplacementNamed(
                          AppPagesNames.HOMEPAGE,
                          arguments: true,
                        );
                      },
                      radius: 30.0,
                      background: AppColors.primaryColor,
                      text: translateLang(context, "continue_new_business"),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
