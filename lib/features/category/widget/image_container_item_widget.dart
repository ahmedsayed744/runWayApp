import 'package:flutter/material.dart';

class ImageContainerItemWidget extends StatelessWidget {
  const ImageContainerItemWidget({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 255,
      decoration: BoxDecoration(
        color: Color(0xffECECEC),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Image.asset(image, width: 134, height: 244),
    );
  }
}