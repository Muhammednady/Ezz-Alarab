import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/text_styles.dart';
import '../../../core/functions/contacts.dart';
import '../../../core/functions/translate.dart';
import '../../../logic/cubit/help_feedback/help_and_feed_back_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg_flutter.dart';

class HelpAndFeedBackScreen extends StatelessWidget {
  const HelpAndFeedBackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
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
                Row(
                  children: [
                    Text(
                      translateLang(context, "help_feedback"),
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
                child: Column(
                  //spacing: 15.0,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20.0),
                    BlocBuilder<HelpAndFeedBackCubit, HelpAndFeedBackState>(
                      builder: (context, state) {
                        return Row(
                          children: [
                            Expanded(
                              child: FaqsContactUsWidget(
                                isActive: state.faq == true,
                                onPressed: () {
                                  context
                                      .read<HelpAndFeedBackCubit>()
                                      .setFaqsOrContactUs(true);
                                },
                                text: translateLang(context, "faqs"),
                              ),
                            ),
                            Expanded(
                              child: FaqsContactUsWidget(
                                isActive: state.faq == false,
                                onPressed: () {
                                  context
                                      .read<HelpAndFeedBackCubit>()
                                      .setFaqsOrContactUs(false);
                                },
                                text: translateLang(context, "contact_us"),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 20.0),
                    BlocBuilder<HelpAndFeedBackCubit, HelpAndFeedBackState>(
                      builder: (context, state) {
                        return Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                context.read<HelpAndFeedBackCubit>().state.faq
                                    ? _getFAQsElements(
                                      context.read<HelpAndFeedBackCubit>().faqs,
                                    )
                                    : _getContactUsElements(
                                      context
                                          .read<HelpAndFeedBackCubit>()
                                          .contacts,
                                      context,
                                    ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _getFAQsElements(List<DataModel> faqs) {
    return Column(
      children: [
        ...List.generate(
          faqs.length,
          (index) => Container(
            margin: const EdgeInsets.only(bottom: 12.0),
            padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 1.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(width: 1.0, color: Color(0xFFF1F5F9)),
            ),
            child: ExpansionTile(
              title: Text(
                faqs[index].title,
                style: AppTextStyles.styles16w700.copyWith(
                  color: Color(0xFF343944),
                ),
              ),

              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: 18.0,
                    right: 18.0,
                    bottom: 10.0,
                  ),
                  child: Text(
                    faqs[index].body,
                    style: AppTextStyles.styles14w500.copyWith(
                      color: AppColors.headerColor,
                      height: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  _getContactUsElements(List<DataModel> contacts, context) {
    return Column(
      children: [
        ...List.generate(
          contacts.length,
          (index) => Container(
            margin: const EdgeInsets.only(bottom: 12.0),
            padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 1.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(width: 1.0, color: Color(0xFFF1F5F9)),
            ),
            child: ExpansionTile(
              leading: SvgPicture.asset(
                contacts[index].image!,
                height: 30.0,
                width: 30.0,
              ),
              title: Text(
                translateLang(context, contacts[index].title),
                style: AppTextStyles.styles16w700.copyWith(
                  color: Color(0xFF343944),
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(width: 20.0),
                      Container(
                        height: 5,
                        width: 5,
                        decoration: BoxDecoration(
                          color: AppColors.headerColor,
                          shape: BoxShape.rectangle,
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            _handleContact( contacts[index],context);
                          },
                          child: Text(
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            selectionColor: AppColors.primaryColor,
                            textAlign: TextAlign.start,
                            contacts[index].body,
                            style: AppTextStyles.styles16w500.copyWith(
                              color: AppColors.headerColor,
                              height: 1,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


  void _handleContact(DataModel object, context) {
    if (object.title.contains("whats_app")) {
      openWhatsApp(object.body, "Hi,how can i help you?");
    } else if (object.title.contains("customer_service")) {
      callNumber(object.body);
    } else {
      launchWebsite(object.body);
    }
  }
}

class FaqsContactUsWidget extends StatelessWidget {
  final bool isActive;
  final String text;
  final VoidCallback onPressed;
  const FaqsContactUsWidget({
    super.key,
    required this.isActive,
    required this.onPressed,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Text(
            text,
            style: AppTextStyles.styles16w500.copyWith(
              color: isActive ? AppColors.primaryColor : AppColors.black,
            ),
          ),
          const SizedBox(height: 5.0),
          Container(
            width: double.infinity,
            height: 3.0,
            decoration: BoxDecoration(
              color: isActive ? AppColors.primaryColor : AppColors.white,
              borderRadius: BorderRadius.circular(20.0),
            ),
          ),
        ],
      ),
    );
  }
}
