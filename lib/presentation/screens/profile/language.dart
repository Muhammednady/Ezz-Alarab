import 'package:ezzalarab/core/functions/black_loading.dart';
import 'package:ezzalarab/core/functions/show_toast.dart';
import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import 'package:toastification/toastification.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/text_styles.dart';
import '../../../core/classes/cache_helper.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/langugae/language_cubit.dart';
import '../../widgets/back_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: FixedLeadingAppBar(leading: AppBackButton(space: 8.0)),
      // appBar: AppBar(
      //   backgroundColor: AppColors.backgroundColor,
      //   leading: AppBackButton(space: 8.0),
      // ),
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
                      translateLang(context, "language"),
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
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: BlocConsumer<LanguageCubit, LanguageState>(
                  listener: (context, state) async{
                    if (state is ChangeLanguageLoadingState) {
                      showLoadingDialogue(context);
                    }
                    if (state is ChangeLanguageSuccessState) {
                      showToast(
                        context,
                        title: "",
                        desc: translateLang(
                          context,
                          "user_lang_change_success",
                        ),
                        type: ToastificationType.success,
                      );
                     
                      Navigator.of(context).pop();
                    }

                     if (state is ChangeLanguageFailureState) {
                      showToast(
                        context,
                        title: "",
                        desc: state.error,
                        type: ToastificationType.error,
                      );
                      Navigator.of(context).pop();
                    }
                  },
                  builder: (context, state) {
                    return BlocBuilder<LanguageCubit, LanguageState>(
                      builder: (context, state) {
                        final cubit = BlocProvider.of<LanguageCubit>(context);
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: SingleChildScrollView(
                            child: Column(
                              //spacing: 15.0,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 20.0),
                                ...List.generate(
                                  cubit.appLangs.length,
                                  (index) => InkWell(
                                    onTap: () {
                                      cubit.changeUserLanguageAPI(
                                        cubit.appLangscodes[index],
                                      );
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(
                                        vertical: 15.0,
                                      ),
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 10.0,
                                            backgroundColor:
                                                CacheHelper.getLang() ==
                                                        cubit
                                                            .appLangscodes[index]
                                                    ? AppColors.primaryColor
                                                    : AppColors.borderColor,
                                            child: CircleAvatar(
                                              radius: 4,
                                              backgroundColor: AppColors.white,
                                            ),
                                          ),
                                          const SizedBox(width: 20.0),
                                          Text(
                                            translateLang(
                                              context,
                                              cubit.appLangs[index],
                                            ),
                                            style: AppTextStyles.styles16w700,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
