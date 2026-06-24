import 'package:flutter/material.dart';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:flutter_svg/flutter_svg.dart';

class InlineMultiSelectDropdown extends StatefulWidget {
  final List<String> items;
  final List<String> selectedItems;
  final void Function(List<String>) onSelectionChanged;
  final String hint;

  const InlineMultiSelectDropdown({
    super.key,
    required this.items,
    required this.selectedItems,
    required this.onSelectionChanged,
    required this.hint,
  });

  @override
  State<InlineMultiSelectDropdown> createState() =>
      _InlineMultiSelectDropdownState();
}

class _InlineMultiSelectDropdownState extends State<InlineMultiSelectDropdown> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Main dropdown field
        GestureDetector(
          onTap: () => setState(() => isExpanded = !isExpanded),
          child: Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(50.0),
              border: Border.all(width: 1.0, color: AppColors.borderColor),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(8.0),

                    decoration: BoxDecoration(
                      color: Color(0xFFF5FEF8).withValues(alpha: 0.3),
                    ),
                    child: Text(
                      widget.selectedItems.isEmpty
                          ? widget.hint
                          : widget.selectedItems.join(' '),
                      style:
                          widget.selectedItems.isEmpty
                              ? AppTextStyles.styles12w500
                              : AppTextStyles.styles12w500.copyWith(
                                color: Color(0xFF0D9488),
                              ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                AnimatedRotation(
                  duration: const Duration(milliseconds: 200),
                  turns: isExpanded ? 0.5 : 0,
                  child: SvgPicture.asset(AppImages.belowArrow),
                ),
              ],
            ),
          ),
        ),

        // Expanded items list
        if (isExpanded)
          Container(
            margin: const EdgeInsets.only(top: 6),
            height: 200.0,
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(width: 1.0, color: AppColors.borderColor),
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Scrollbar(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: widget.items.length,
                itemBuilder: (context, index) {
                  final item = widget.items[index];
                  final isSelected = widget.selectedItems.contains(item);
                  return GestureDetector(
                    onTap: () {
                      final updated = List<String>.from(widget.selectedItems);
                      if (isSelected) {
                        updated.remove(item);
                      } else {
                        updated.add(item);
                      }
                      widget.onSelectionChanged(updated);
                      setState(() {}); // rebuild to reflect highlight
                    },
                    child: Container(
                      color:
                          isSelected ? Color(0xFFF5FEF8) : Colors.transparent,
                      padding: const EdgeInsets.symmetric(
                        vertical: 12.0,
                        horizontal: 16.0,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              item,
                              style: AppTextStyles.styles14w400.copyWith(
                                color:
                                    isSelected
                                        ? Color(0xFF0D9488)
                                        : Colors.black,
                              ),
                            ),
                          ),
                          if (isSelected)
                            Icon(
                              Icons.check_circle,
                              color: Color(0xFF0D9488),
                              size: 20,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}
