
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class DescriptionBoxWidget extends StatelessWidget {
  const DescriptionBoxWidget({
    super.key,
    required this.description,
    required this.price,
  });
  final String description;
  final double price;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            description,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              fontFamily: "Inter",
            ),
          ),
          Gap(5),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "\$$price".toString(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: "Inter",
                ),
              ),
              Icon(Icons.favorite_border_outlined),
            ],
          ),
        ],
      ),
    );
  }
}
