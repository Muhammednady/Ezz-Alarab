import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:flutter/material.dart';

class LanguageSectionWidget extends StatelessWidget {
  final String selectedLanguage;
  final List<String> languages;
  final Function(String) onLanguageSelected;
  final String title;

  const LanguageSectionWidget({
    Key? key,
    required this.selectedLanguage,
    required this.languages,
    required this.onLanguageSelected,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(translateLang(context, title), style: AppTextStyles.styles14w700),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children:
              languages.map((lang) {
                return ChoiceChip(
                  label: Text(lang),
                  selected: selectedLanguage == lang,
                  selectedColor: AppColors.primaryColor.withOpacity(0.2),
                  labelStyle: TextStyle(
                    color:
                        selectedLanguage == lang
                            ? AppColors.primaryColor
                            : Colors.grey,
                  ),
                  onSelected: (selected) {
                    if (selected) onLanguageSelected(lang);
                  },
                );
              }).toList(),
        ),
      ],
    );
  }
}
