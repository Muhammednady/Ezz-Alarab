import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/data/models/home_page/home/categories_list_model.dart';
import 'package:flutter/material.dart';

class CategoryPickerBottomSheet extends StatefulWidget {
  final List<Categorry> allCategories;
  final List<int> selectedCategoryIds;
  final Function(List<int>) onCategoriesSelected;

  const CategoryPickerBottomSheet({
    Key? key,
    required this.allCategories,
    required this.selectedCategoryIds,
    required this.onCategoriesSelected,
  }) : super(key: key);

  @override
  State<CategoryPickerBottomSheet> createState() =>
      _CategoryPickerBottomSheetState();
}

class _CategoryPickerBottomSheetState extends State<CategoryPickerBottomSheet> {
  late List<int> _tempSelectedIds;

  @override
  void initState() {
    super.initState();
    _tempSelectedIds = List.from(widget.selectedCategoryIds);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                translateLang(context, "select_categories"),
                style: AppTextStyles.styles16w700,
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const Divider(),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: widget.allCategories.length,
              itemBuilder: (context, groupIndex) {
                final group = widget.allCategories[groupIndex];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Group Header
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 8.0,
                      ),
                      child: Text(
                        group.name ?? "N/M",
                        style: AppTextStyles.styles16w700.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    // Group Items
                    ...group.items!.map((category) {
                      final isSelected = _tempSelectedIds.contains(category.id);
                      return CheckboxListTile(
                        title: Row(
                          children: [
                            // Category Icon
                            if (category.icon != null)
                              Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: Image.network(
                                  category.icon ?? "",
                                  width: 24,
                                  height: 24,
                                  errorBuilder:
                                      (context, error, stack) => Icon(
                                        Icons.category,
                                        size: 24,
                                        color: AppColors.primaryColor,
                                      ),
                                ),
                              ),
                            // Category Name
                            Expanded(
                              child: Text(
                                category.name ?? "N/M",
                                style: AppTextStyles.styles14w500Label,
                              ),
                            ),
                          ],
                        ),
                        value: isSelected,
                        controlAffinity: ListTileControlAffinity.trailing,
                        activeColor: AppColors.primaryColor,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ),
                        onChanged: (bool? value) {
                          setState(() {
                            if (value == true) {
                              _tempSelectedIds.add(category.id ?? 0);
                            } else {
                              _tempSelectedIds.remove(category.id);
                            }
                          });
                        },
                      );
                    }).toList(),
                    const Divider(),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                widget.onCategoriesSelected(_tempSelectedIds);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              child: Text(
                translateLang(context, "done"),
                style: AppTextStyles.styles14w700.copyWith(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Helper function to show the bottom sheet
void showCategoryPicker({
  required BuildContext context,
  required List<Categorry> allCategories,
  required List<int> selectedCategoryIds,
  required Function(List<int>) onCategoriesSelected,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder:
        (context) => CategoryPickerBottomSheet(
          allCategories: allCategories,
          selectedCategoryIds: selectedCategoryIds,
          onCategoriesSelected: onCategoriesSelected,
        ),
  );
}
