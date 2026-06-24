import 'package:ezzalarab/constants/app_colors.dart';
import 'package:ezzalarab/constants/text_styles.dart';
import 'package:ezzalarab/core/functions/translate.dart';
import 'package:ezzalarab/logic/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:ezzalarab/presentation/widgets/shimmer_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocationText extends StatelessWidget {
  const LocationText({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditProfileCubit, EditProfileState>(
      builder: (context, state) {
        if (state is GetCurrentLocationDetailsLoadingState) {
          return buildShimmerLoader(context, height: 13.0, width: 70.0);
        }

        if (state is GetCurrentLocationDetailsSuccessState) {
          return Text(
            state.position,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: AppTextStyles.styles16w500.copyWith(color: AppColors.white),
          );
        }

        return Text(
          translateLang(context, "no_location_found"),
          style: AppTextStyles.styles16w500.copyWith(color: AppColors.white),
        );
      },
    );
  }
}
