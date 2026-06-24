import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SocialMediaButton extends StatelessWidget {

  const SocialMediaButton({super.key, required this.image,required this.onPressed, required this.dimension});
  final String image;
  final double dimension;
  final  Function onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        onPressed();
      },
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(
            width: 1.0,
            color: const Color(0xffEFF0F6)
          ),
        ),
        child: SvgPicture.asset(image),
      ),
    );

  }
}
