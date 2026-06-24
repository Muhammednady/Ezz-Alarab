import 'package:ezzalarab/presentation/widgets/custom_appbar.dart';

import '../../constants/app_colors.dart';
import '../../constants/text_styles.dart';
import '../../core/functions/translate.dart';
import 'package:flutter/material.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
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
                      translateLang(context, "chat"),
                      style: AppTextStyles.styles18w700.copyWith(
                        fontFamily: AppTextStyles.ibmArabic,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
                const SizedBox(height: 10.0),
                Text(
                  translateLang(context, "chat_desc"),
                  style: AppTextStyles.styles16w400.copyWith(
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
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        spacing: 10.0,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20.0),
                    
                          MessageCard(
                            alignment: Alignment.centerRight,
                            message: "Hello",
                            sender: true,
                          ),
                    
                          MessageCard(
                            alignment: Alignment.centerLeft,
                            message: "Hello , How are you ?",
                            sender: false,
                          ),
                          MessageCard(
                            alignment: Alignment.centerRight,
                            message: "Iam fine , and you",
                            sender: true,
                          ),
                          MessageCard(
                            alignment: Alignment.centerLeft,
                            message: "So Well , where are you ?",
                            sender: false,
                          ),
                    
                          MessageCard(
                            alignment: Alignment.centerRight,
                            message: "I was in the GYM",
                            sender: true,
                          ),
                          MessageCard(
                            alignment: Alignment.centerLeft,
                            message: "why didn't tell me",
                            sender: false,
                          ),
                          MessageCard(
                            alignment: Alignment.centerLeft,
                            message: "Iam so upset with you",
                            sender: false,
                          ),
                          const SizedBox(height: 190.0,),
                          
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 15.0),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: "Type Your Message",
                            hintStyle: TextStyle(
                              fontSize: 16.0,
                              color: AppColors.hintColor,
                              fontWeight: FontWeight.w300,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30.0),
                              borderSide: BorderSide(
                                color: AppColors.borderColor,
                                width: 1.0,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30.0),
                              borderSide: BorderSide(
                                color: AppColors.borderColor,
                                width: 1.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                 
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

class MessageCard extends StatelessWidget {
  final Alignment alignment;
  final bool sender;
  final String message;
  const MessageCard({
    super.key,
    required this.alignment,
    required this.message,
    required this.sender,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: sender ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          color: sender ? AppColors.senderrColor : AppColors.receiverColor,
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: Text(
          message,
          style: AppTextStyles.styles16w400.copyWith(
            color: sender ? AppColors.white : AppColors.black,
          ),
        ),
      ),
    );
  }
}
