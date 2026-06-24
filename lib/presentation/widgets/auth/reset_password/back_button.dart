import 'package:flutter/material.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({
    super.key, required this.onTap,
  });
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: InkWell(
        onTap: (){
          onTap();
        },
        child: Container(
          margin: const EdgeInsets.only(
              top: 55
          ),
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            border: Border.all(
              width: 1,
              color: const Color(0xffCFDBEC),
            ),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: const Padding(
            padding: EdgeInsets.only(left: 8.0),
            child: Icon(Icons.arrow_back_ios,size: 22,),
          ),
        ),
      ),
    );
  }
}