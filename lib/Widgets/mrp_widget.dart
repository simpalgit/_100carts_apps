import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Utils/appcolors.dart';

class MrpWidget extends StatelessWidget {
  final int offerCost, cost;
  final double offerSize, costSize;
  const MrpWidget(
      {super.key,
      required this.cost,
      required this.offerCost,
      required this.costSize,
      required this.offerSize});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Purple pill with current price
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [primaryPurple, Color(0xFF5C00C2)],
            ),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            "\u{20B9}$offerCost",
            style: GoogleFonts.mukta(
                fontWeight: FontWeight.bold,
                fontSize: offerSize,
                color: whiteColor),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          "\u{20B9}$cost",
          style: GoogleFonts.mukta(
              decoration: TextDecoration.lineThrough,
              decorationColor: Colors.grey,
              decorationThickness: 2.0,
              fontSize: costSize,
              color: Colors.grey),
        ),
      ],
    );
  }
}
