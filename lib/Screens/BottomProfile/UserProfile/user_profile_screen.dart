import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carts_app/Utils/appcolors.dart';
import 'package:carts_app/Utils/common_functions.dart';
import 'package:carts_app/Widgets/common_appbar.dart';
import 'package:carts_app/Widgets/input_fields.dart';

import 'user_profile_controller.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _PartnerProfileScreenState();
}

class _PartnerProfileScreenState extends State<UserProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  final controller = Get.put(UserProfileController());
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      controller.initData();
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
      child: Scaffold(
        appBar: commonAppBar(context: context, heading: "Profile"),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 15),
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.network(
                  'https://www.pngall.com/wp-content/uploads/5/User-Profile-PNG-Image.png',
                  height: 100,
                  width: 130,
                  fit: BoxFit.fill,
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      StepperTextField(
                        rOnly: true,
                        pre: const Icon(
                          CupertinoIcons.person,
                          color: blackColor,
                        ),
                        controllerValue: controller.ctlName.value,
                        inputType: TextInputType.text,
                        validate: (val) {
                          if (val!.isEmpty) {
                            return "Username can't be empty.";
                          } else {
                            return null;
                          }
                        },
                        onTap: () {},
                        hintValue: "Username",
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      StepperTextField(
                        mLength: 10,
                        pre: const Icon(
                          CupertinoIcons.phone,
                          color: primaryColor,
                        ),
                        rOnly: true,
                        controllerValue: controller.ctlMobile.value,
                        inputType: TextInputType.phone,
                        validate: (val) {
                          return null;
                        },
                        onTap: () {},
                        hintValue: "Mobile",
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      StepperTextField(
                        pre: const Icon(
                          CupertinoIcons.mail,
                          color: primaryColor,
                        ),
                        rOnly: true,
                        controllerValue: controller.ctlEmail.value,
                        inputType: TextInputType.emailAddress,
                        validate: (val) {
                          if (val!.isEmpty) {
                            return "Email can't be empty.";
                          } else {
                            return null;
                          }
                        },
                        onTap: () {},
                        hintValue: "Email",
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      // Referral Code Card
                      Obx(() {
                        final refCode = controller.ctlReferralCode.value.text;
                        if (refCode.isEmpty) return const SizedBox.shrink();
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F5FF),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFBFDBFE)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.card_giftcard, color: primaryColor),
                                  const SizedBox(width: 8),
                                  Text(
                                    "My Referral Code",
                                    style: GoogleFonts.mukta(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "Share this referral code with friends. When they create an account, you will earn reward money directly into your wallet!",
                                style: GoogleFonts.mukta(
                                  fontSize: 13,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: primaryColor.withOpacity(0.3)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      refCode,
                                      style: GoogleFonts.mukta(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 2,
                                        color: primaryColor,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        Clipboard.setData(ClipboardData(text: refCode));
                                        CommonFunctions.showSuccessSnackbar("Referral code copied to clipboard!");
                                      },
                                      child: const Row(
                                        children: [
                                          Icon(Icons.copy, size: 18, color: primaryColor),
                                          SizedBox(width: 4),
                                          Text(
                                            "Copy",
                                            style: TextStyle(
                                              color: primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
