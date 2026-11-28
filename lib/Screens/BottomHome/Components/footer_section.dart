import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Utils/common_functions.dart';
import 'package:carts_app/Utils/images.dart';

class BottomFooter extends StatelessWidget {
  const BottomFooter({super.key});

  static const String contactPhone = "9923023977";
  static const String instagramUrl =
      "https://www.instagram.com/100carts2026?utm_source=qr&vrfl=eXZzbzZudm84ODF0";
  static const String youtubeUrl =
      "https://youtube.com/@100carts-g6y?si=Llxl0ItdL2ooAQuv";
  static const String whatsappUrl =
      "https://whatsapp.com/channel/0029VbCWDI5LNSZxnwFwzt17";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
                child: IconImage(
              imageString: Images.contact,
              onTap: () => CommonFunctions().makePhoneCall(contactPhone),
              title: "Contact Us",
            )),
            Expanded(
                child: IconImage(
              imageString: Images.instagram,
              onTap: () => CommonFunctions().launchURL(instagramUrl),
              title: "Instagram",
            )),
            Expanded(
                child: IconImage(
              imageString: Images.youtube,
              onTap: () => CommonFunctions().launchURL(youtubeUrl),
              title: "Youtube",
            )),
            Expanded(
                child: IconImage(
              imageString: Images.whatsapp,
              onTap: () => CommonFunctions().launchURL(whatsappUrl),
              title: "Whatsapp",
            ))
          ],
        )
      ],
    );
  }
}

class IconImage extends StatelessWidget {
  final String imageString, title;
  final VoidCallback onTap;

  const IconImage(
      {super.key,
      required this.imageString,
      required this.onTap,
      required this.title});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          SvgPicture.asset(
            imageString,
            height: 30,
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            title,
            style: GoogleFonts.mukta(fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}
