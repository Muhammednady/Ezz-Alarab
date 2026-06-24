import 'dart:developer';
import 'package:ezzalarab/logic/cubit/switch_business/switch_business_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg_flutter.dart';

import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/text_styles.dart';
import '../../../../core/functions/translate.dart';

import '../../../widgets/custom_appbar.dart';
import '../../../widgets/custom_elevated_btn.dart';

class PersonalBusinessScreen extends StatefulWidget {
  const PersonalBusinessScreen({super.key});

  @override
  State<PersonalBusinessScreen> createState() => _ListBusinessScreenState();
}

class _ListBusinessScreenState extends State<PersonalBusinessScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SwitchBusinessCubit>().getVendorBusinesses();
  }

  bool _isPersonal = true;
  String? businessType = "personal";
  _toggleBusinessType() {
    setState(() {
      _isPersonal = !_isPersonal;
      if (_isPersonal) {
        businessType = "personal";
      } else {
        businessType = "organization";
      }
    });
  }

  //organization or personal
  _navigateTo(BuildContext context) {
    Navigator.of(
      context,
    ).pushNamed(AppPagesNames.LISTBUSINESS, arguments: businessType);
  }

  _handleRouting() {
    final cubit = context.read<SwitchBusinessCubit>();
    if (cubit.state is GetVendorBusinessesFailureState) {
      cubit.getVendorBusinesses();
      return;
    }
    if (cubit.state is GetVendorBusinessesSuccessState) {
      if ((cubit.state as GetVendorBusinessesSuccessState)
          .businessess
          .isEmpty) {
        Navigator.of(
          context,
        ).pushNamed(AppPagesNames.ADD_BUSINESS, arguments: businessType);
      } else {
        _navigateTo(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      persistentFooterButtons: [
        BlocListener<SwitchBusinessCubit, SwitchBusinessState>(
          listener: (context, state) {
            if (state is GetVendorBusinessesLoadingState) {
               log(state.runtimeType.toString());
                log("-==================================");
              //showLoadingDialogue(context);
            }
            if (state is GetVendorBusinessesSuccessState ||
                state is GetVendorBusinessesFailureState) {
               log(state.runtimeType.toString());
             // Navigator.pop(context);
            }
          },
          child: CustomElevatedButton(
            fun: () {
              _handleRouting();
            },
            radius: 30.0,
            background: AppColors.primaryColor,
            text: translateLang(context, "next"),
          ),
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
                //border: Border
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15.0),
                    Text(
                      translateLang(context, "select_business_type"),
                      style: AppTextStyles.styles18w700.copyWith(
                        fontFamily: AppTextStyles.ibmArabic,
                      ),
                    ),
                    const SizedBox(height: 15.0),
                    Text(
                      translateLang(context, "customize_business"),
                      style: AppTextStyles.styles14w500.copyWith(
                        fontFamily: AppTextStyles.ibmArabic,
                      ),
                    ),
                    const SizedBox(height: 10.0),

                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: _toggleBusinessType,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.0),
                                border: Border.all(
                                  width: 1.0,
                                  color:
                                      _isPersonal
                                          ? AppColors.primaryColor
                                          : const Color(0xFFCBD5E1),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    AppImages.personal,
                                    width: 166.0,
                                    height: 188.0,
                                    fit: BoxFit.contain,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10.0,
                                    ),
                                    child: Text(
                                      translateLang(context, "personal"),
                                      style: AppTextStyles.styles16w700
                                          .copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10.0),
                        Expanded(
                          child: GestureDetector(
                            onTap: _toggleBusinessType,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.0),
                                border: Border.all(
                                  width: 1.0,
                                  color:
                                      !_isPersonal
                                          ? AppColors.primaryColor
                                          : const Color(0xFFCBD5E1),
                                ),
                              ),
                              child: Column(
                                children: [
                                  SvgPicture.asset(
                                    fit: BoxFit.contain,
                                    AppImages.business,
                                    width: 166.0,
                                    height: 188.0,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10.0,
                                    ),
                                    child: Text(
                                      translateLang(context, "business"),
                                      style: AppTextStyles.styles16w700
                                          .copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          //const Spacer(),
          const SizedBox(height: 10.0),
        ],
      ),
    );
  }
}
