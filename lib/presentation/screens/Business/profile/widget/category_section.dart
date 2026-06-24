import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/home_page/home/categories_list_model.dart';
import 'package:flutter/material.dart';

class CategoriesSectionWidget extends StatelessWidget {
  final List<int> selectedCategoryIds;
  final List<Items> availableCategories;
  final VoidCallback onTap;

  const CategoriesSectionWidget({
    Key? key,
    required this.selectedCategoryIds,
    required this.availableCategories,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          translateLang(context, "category"),
          style: AppTextStyles.styles14w700,
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(
                color:
                    selectedCategoryIds.isEmpty
                        ? Colors.red.shade300
                        : AppColors.borderColor,
              ),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    selectedCategoryIds.isEmpty
                        ? translateLang(context, "select_categories")
                        : availableCategories
                            .where(
                              (cat) => selectedCategoryIds.contains(cat.id),
                            )
                            .map((e) => e.name)
                            .join(', '),
                    style: AppTextStyles.styles14w500.copyWith(
                      color:
                          selectedCategoryIds.isEmpty
                              ? AppColors.borderColor
                              : AppColors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(Icons.arrow_drop_down, color: AppColors.borderColor),
              ],
            ),
          ),
        ),
        if (selectedCategoryIds.isEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 8),
            child: Text(
              translateLang(context, "category_required"),
              style: TextStyle(color: Colors.red.shade700, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
