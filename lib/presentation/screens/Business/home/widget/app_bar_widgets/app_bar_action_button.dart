import 'package:ezzalarab/presentation/screens/Business/home/widget/app_bar_widgets/switch_vendor_button.dart';
import 'package:flutter/material.dart';

import 'notification_button.dart';

class AppBarActionButtons extends StatelessWidget {
  const AppBarActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [SwitchVendorButton(), NotificationButton()],
    );
  }
}
