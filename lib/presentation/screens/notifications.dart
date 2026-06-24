import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_images_path.dart';
import '../../constants/text_styles.dart';
import '../../core/functions/translate.dart';
import '../../logic/cubit/notifications/notifications_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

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
                      translateLang(context, "notifications"),
                      style: AppTextStyles.styles18w700.copyWith(
                        fontFamily: AppTextStyles.ibmArabic,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        translateLang(context, "mark_as_read"),
                        style: AppTextStyles.styles14w700.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),  
                const SizedBox(height: 10.0),
                Text(
                  "You have 5 unread messages",
                  style: AppTextStyles.styles16w500.copyWith(
                    color: AppColors.hintColor,
                  ),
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
                border: Border.all(color: AppColors.borderColor, width: 1.0),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  spacing: 15.0,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15.0),
                    BlocBuilder<NotificationsCubit, NotificationsState>(
                      builder: (context, state) {
                        return Row(
                          children: [
                            Expanded(
                              child: ReadStatusWidget(
                                isActive: state.all == true,
                                onPressed: () {
                                  context
                                      .read<NotificationsCubit>()
                                      .getAllOrUnread(true);
                                },
                                text: translateLang(context, "all"),
                              ),
                            ),
                            Expanded(
                              child: ReadStatusWidget(
                                isActive: state.all == false,
                                onPressed: () {
                                  context
                                      .read<NotificationsCubit>()
                                      .getAllOrUnread(false);
                                },
                                text: translateLang(context, "unread"),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            ...List.generate(
                              7,
                              (index) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10.0,
                                ),
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color:
                                        index % 2 == 0
                                            ? AppColors.tertiary
                                            : AppColors.white,
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  child: Row(
                                    children: [
                                     // const SizedBox(width: 10.0,),
                                      Image.asset(
                                        AppImages.avatar,
                                        height: 80.0,
                                        width: 80.0,
                                        fit: BoxFit.cover,
                                      ),
                                      const SizedBox(width: 10.0),
                                      Expanded(
                                        child: Container(
                                          // color: Colors.amber,
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Partrick",
                                                style:
                                                    AppTextStyles.styles18w700,
                                              ),
                                              const SizedBox(height: 10.0),
                                              Text(
                                                "15 minutes ago",
                                                style:
                                                    AppTextStyles.styles16w400,
                                              ),
                                            ],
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
                      ),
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
}

class ReadStatusWidget extends StatelessWidget {
  final bool isActive;
  final String text;
  final VoidCallback onPressed;
  const ReadStatusWidget({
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
