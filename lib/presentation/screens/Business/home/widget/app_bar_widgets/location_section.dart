import 'package:ezzalarab/presentation/screens/Business/home/widget/app_bar_widgets/location_button.dart';
import 'package:flutter/material.dart';

import 'greeting_text.dart';

class LocationSection extends StatelessWidget {
  const LocationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [GreetingText(), LocationButton()],
        ),
      ),
    );
  }
}
