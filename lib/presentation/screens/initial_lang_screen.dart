import '../../constants/app_colors.dart';
import '../../constants/app_pages_names.dart';
import '../../constants/text_styles.dart';
import '../../core/functions/translate.dart';
import '../../logic/cubit/langugae/language_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InitialLangScreen extends StatelessWidget {
  const InitialLangScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Make status bar transparent
        statusBarIconBrightness:
            Brightness.dark, // Set status bar icons to dark
        systemNavigationBarColor: Colors.white, // Set navigation bar color
        systemNavigationBarIconBrightness:
            Brightness.dark, // Set navigation bar icons to dark
      ),
    );
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/splash.png', // Make sure the image exists and is listed in pubspec.yaml
                width: 120,
                height: 122,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 40),
              BlocConsumer<LanguageCubit, LanguageState>(
                listener: (context, state) {
                  if (state is LanguageChanged) {
                    
                    Navigator.pushReplacementNamed(context, AppPagesNames.LOGIN);
                  }
                },
                builder: (context, state) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LanguageButton(
                        languageKey: 'english',
                        onPressed: () {
                          BlocProvider.of<LanguageCubit>(
                            context,
                          ).changeLanguage("en");
                        },
                      ),
                      const SizedBox(width: 20),
                      LanguageButton(
                        languageKey: 'arabic',
                        onPressed: () {
                          BlocProvider.of<LanguageCubit>(
                            context,
                          ).changeLanguage("ar");
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LanguageButton extends StatelessWidget {
  final String languageKey;
  final VoidCallback onPressed;
  const LanguageButton({
    super.key,
    required this.languageKey,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
          side: BorderSide(
            color: AppColors.secondary, // Set border color
            width: 1, // Set border width
          ),
        ),
        backgroundColor: AppColors.tertiary, // Set button color
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 15),
      ),
      onPressed: onPressed,
      child: Text(
        translateLang(context, languageKey),
        style: AppTextStyles.styles16w500.copyWith(
          color: AppColors.primaryColor, // Set text color
        ),
      ),
    );
  }
}
