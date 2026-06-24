import '../../constants/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

Widget buildShimmerLoader(BuildContext context,
    {double height = 20.0, double width = 50.0, double radius = 10.0}) {
  return Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
          color: Colors.grey, borderRadius: BorderRadius.circular(radius)),
    ),
  );
}

class MyErrorWidget extends StatelessWidget {
  final String message;
  const MyErrorWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/images/empty-data.png",
                height: 150, width: 150),
            const SizedBox(height: 20),
            Text(
              textAlign: TextAlign.center,
              message,
              style: AppTextStyles.styles16w500,
            ),
          ],
        ),
      ),
    );
  }
}
