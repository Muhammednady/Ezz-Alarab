// import 'package:ezzalarab/constants/app_images_path.dart';
// import 'package:ezzalarab/constants/text_styles.dart';
// import 'package:flutter/material.dart';
// import 'package:svg_flutter/svg.dart';

// class FavorietWidget extends StatelessWidget {
//   final String image;
//   final String field;
//   final VoidCallback onPressed;
//   const FavorietWidget({
//     super.key,
//     required this.image,
//     required this.field,
//     required this.onPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onPressed,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
//         child: Row(
//           children: [
//             SvgPicture.asset(image, height: 25.0, width: 25.0),
//             // SvgPicture.asset(image, height: 90.0, width: 90.0),
//             const SizedBox(width: 10.0),
//             Text(field, style: AppTextStyles.styles16w700),
//             const Spacer(),
//             SvgPicture.asset(AppImages.rightArrow),
//           ],
//         ),
//       ),
//     );
//   }
// }
