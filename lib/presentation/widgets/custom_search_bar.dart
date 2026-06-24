import '../../constants/app_colors.dart';
import '../../constants/app_images_path.dart';
import '../../constants/text_styles.dart';
import '../../core/functions/translate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSearchBar extends StatelessWidget {
  final Function(String) onChanged;
  const CustomSearchBar({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      onChanged: onChanged,
      controller: TextEditingController(),
      leading: Image.asset(
        "assets/images/search.png",
        height: 25.0,
        width: 25.0,
      ),

      padding: WidgetStateProperty.all<EdgeInsets>(
        const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
      ),

      backgroundColor: WidgetStatePropertyAll<Color>(AppColors.white),
      hintStyle: WidgetStatePropertyAll<TextStyle>(
        AppTextStyles.styles16w500.copyWith(color: AppColors.heavyGrey),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
      ),

      textStyle: WidgetStatePropertyAll<TextStyle>(
        AppTextStyles.styles16w500.copyWith(color: AppColors.heavyGrey),
      ),

      elevation: WidgetStateProperty.all<double>(0.0),

      hintText: translateLang(context, "search"),
    );
  }
}

class FilterButton extends StatelessWidget {
  final VoidCallback onTap;
  final double size;
  final radius;
  const FilterButton({super.key, required this.onTap, this.size = 15.0, this.radius=50.0});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      style: ButtonStyle(
        alignment: Alignment.center,
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
        ),
        backgroundColor: WidgetStatePropertyAll(AppColors.white),
        padding: WidgetStatePropertyAll(EdgeInsets.all(size)),
      ),
      icon: SvgPicture.asset(AppImages.filter, height: 20.0, width: 20.0),
    );
  }
}





      // trailing: [
      //   Container(
      //     decoration: BoxDecoration(
      //       color: AppColors.primaryColor,
      //       borderRadius: BorderRadius.circular(
      //         12.0,
      //       ),
      //     ),
      //     child: IconButton(
      //       icon: SvgPicture.asset(
      //         AppImages.searchSVG,
      //         height: 30.0,
      //         width: 30.0,
      //       ),
      //       onPressed: () {
      //         // Handle search button press
      //       },
      //     ),
      //   ),
      // ],