// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:ezzalarab/constants/app_colors.dart';

class DottedLineWidget extends StatelessWidget {
  final double width;
  final Color color;

  const DottedLineWidget({
    Key? key,
    this.width = 200,
    this.color = const Color(0xFFD2D6DB),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 1.0,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: color,
            width: 1.0,
            style: BorderStyle.solid,
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class NetworkImageWidget extends StatelessWidget {
  final String imageUrl;
  Color? errorColor;
  double height;
  double width;
  NetworkImageWidget({
    Key? key,
    required this.imageUrl,
    this.errorColor,
    this.height = 50.0,
    this.width = 50.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.0),
      child: FadeInImage(
        fit: BoxFit.cover,
        width: height,
        height: width,
        placeholder: AssetImage("assets/images/load_image.png"),
        image: NetworkImage(
          scale: 1,
          imageUrl, // Example placeholder
        ),
        imageErrorBuilder:
            (context, error, stackTrace) => Icon(
              Icons.error,
              size: 50.0,
              color: errorColor ?? AppColors.borderColor,
            ),
      ),
    );
  }
}
