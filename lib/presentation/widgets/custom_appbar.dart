import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/presentation/widgets/back_btn.dart';
import 'package:flutter/material.dart';

class FixedLeadingAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final bool centerTitle;
  final double space;

  const FixedLeadingAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.centerTitle = true,
    this.space = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr, // Always keep leading on left
      child: AppBar(
        title: Text(title ?? '', style: AppTextStyles.styles18w700),
        leading: leading ?? AppBackButton(space: space),
        actions: actions,
        backgroundColor: backgroundColor ?? AppColors.backgroundColor,
        centerTitle: centerTitle,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0.0,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
