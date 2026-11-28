import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Screens/BottomHome/Components/deals_section.dart';
import 'package:carts_app/Utils/appcolors.dart';

class DealsTabScreen extends StatelessWidget {
  const DealsTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: homeBackColor,
      appBar: AppBar(
        backgroundColor: homeBackColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'Deals',
          style: GoogleFonts.mukta(
            color: blackColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(6, 8, 6, 24),
        child: HotDeals(),
      ),
    );
  }
}
