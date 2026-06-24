import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/constants/app_pages_names.dart';
import 'package:ezzalarab/presentation/screens/Business/home/widget/app_bar_widgets/location_text.dart';
import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';

class LocationButton extends StatelessWidget {
  const LocationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:
          () => Navigator.pushNamed(context, AppPagesNames.services_location),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          SvgPicture.asset(AppImages.location, height: 20.0, width: 20.0),
          const SizedBox(width: 5.0),
          Expanded(child: LocationText()),
        ],
      ),
    );
  }
}
