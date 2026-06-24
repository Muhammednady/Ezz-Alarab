// presentation/screens/Business/profile/widget/business_selector_widget.dart
import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/data/models/business/business_account.dart';
import 'package:flutter/material.dart';
import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';

class BusinessSelector extends StatelessWidget {
  final BusinessItem? selectedBusiness; // ✅ nullable
  final List<BusinessItem> allBusinesses; // ✅ كل الـ businesses
  final Function(BusinessItem) onBusinessSelected;
  final VoidCallback? onAddNewBusiness;
  final bool isLoading;

  const BusinessSelector({
    Key? key,
    this.selectedBusiness, // ✅ مش required
    required this.allBusinesses,
    required this.onBusinessSelected,
    this.onAddNewBusiness,
    this.isLoading = false,
  }) : super(key: key);

  void _showBusinessPopup(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder:
          (context) => BusinessPopup(
            selectedBusiness: selectedBusiness,
            allBusinesses: allBusinesses,
            onBusinessSelected: (business) {
              onBusinessSelected(business);
              Navigator.pop(context);
            },
            onAddNewBusiness:
                () => Navigator.of(context).pushNamed(
                  AppPagesNames.LISTBUSINESS,
                  arguments: 'organization',
                ),
            isLoading: isLoading,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Logo
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade300, width: 1.5),
              color: Colors.white,
            ),
            child:
                selectedBusiness?.logoUrl != null &&
                        selectedBusiness!.logoUrl!.isNotEmpty
                    ? ClipOval(
                      child: Image.network(
                        selectedBusiness!.logoUrl!,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (context, error, stackTrace) => _buildDefaultLogo(),
                      ),
                    )
                    : _buildDefaultLogo(),
          ),
          const SizedBox(width: 12),

          // Business Name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  selectedBusiness?.businessName ??
                      translateLang(context, 'Select_Business'),
                  style: AppTextStyles.styles18w700.copyWith(
                    color:
                        selectedBusiness == null ? Colors.grey.shade500 : null,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (selectedBusiness == null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      translateLang(context, 'Tap_to_choose'),
                      style: AppTextStyles.styles12w500.copyWith(
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ),
                if (isLoading)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      translateLang(context, 'Switching'),
                      style: AppTextStyles.styles12w500.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Arrow Button
          InkWell(
            onTap: isLoading ? null : () => _showBusinessPopup(context),
            borderRadius: BorderRadius.circular(50),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(50),
              ),
              child:
                  isLoading
                      ? SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primaryColor,
                          ),
                        ),
                      )
                      : Icon(
                        Icons.keyboard_arrow_down,
                        color: AppColors.black,
                        size: 24,
                      ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultLogo() {
    return Center(
      child: Icon(Icons.business, color: Colors.grey.shade400, size: 24),
    );
  }
}

// Business Popup Widget
class BusinessPopup extends StatelessWidget {
  final BusinessItem? selectedBusiness; // ✅ nullable
  final List<BusinessItem> allBusinesses; // ✅ كل الـ businesses
  final Function(BusinessItem) onBusinessSelected;
  final VoidCallback? onAddNewBusiness;
  final bool isLoading;

  const BusinessPopup({
    Key? key,
    this.selectedBusiness,
    required this.allBusinesses,
    required this.onBusinessSelected,
    this.onAddNewBusiness,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 20),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  translateLang(context, 'Select_Your_Business'),
                  style: AppTextStyles.styles18w700,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // All Businesses List
            ...allBusinesses.map(
              (business) => _buildBusinessItem(
                context,
                business,
                isSelected:
                    selectedBusiness?.id == business.id, // ✅ مقارنة بالـ ID
              ),
            ),

            const SizedBox(height: 16),

            // Add New Business Button
            if (onAddNewBusiness != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : onAddNewBusiness,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      translateLang(context, 'Add_new_business'),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
          ],
        ),
      ),
    );
  }

  Widget _buildBusinessItem(
    BuildContext context,
    BusinessItem business, {
    required bool isSelected,
  }) {
    return InkWell(
      onTap: isLoading ? null : () => onBusinessSelected(business),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? AppColors.primaryColor.withOpacity(0.1)
                  : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Logo
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color:
                      isSelected
                          ? AppColors.primaryColor
                          : Colors.grey.shade300,
                  width: 1.5,
                ),
                color: Colors.white,
              ),
              child:
                  business.logoUrl != null && business.logoUrl!.isNotEmpty
                      ? ClipOval(
                        child: Image.network(
                          business.logoUrl!,
                          fit: BoxFit.cover,
                          errorBuilder:
                              (context, error, stackTrace) =>
                                  _buildDefaultLogo(),
                        ),
                      )
                      : _buildDefaultLogo(),
            ),
            const SizedBox(width: 12),

            // Business Name
            Expanded(
              child: Text(
                business.businessName ?? 'Unknown Business',
                style: AppTextStyles.styles16w600.copyWith(
                  color:
                      isSelected
                          ? AppColors.primaryColor
                          : Colors.grey.shade800,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Check Mark
            if (isSelected)
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 18),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefaultLogo() {
    return Center(
      child: Icon(Icons.business, color: Colors.grey.shade400, size: 24),
    );
  }
}
