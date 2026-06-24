import 'package:ezzalarab/constants/app_images_path.dart';
import 'package:ezzalarab/logic/cubit/home_pages/home_page/homepage_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg.dart';

class SwitchVendorButton extends StatelessWidget {
  const SwitchVendorButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: SvgPicture.asset(AppImages.switch_vendor),
      onPressed: () => context.read<HomepageCubit>().changeRole(),
    );
  }
}
