import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:groceryapp/common/color_extension.dart';
import 'package:groceryapp/common_widget/round_button.dart';
import 'package:groceryapp/view/login/verification_view.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  TextEditingController txtMobile = TextEditingController();
  FlCountryCodePicker countryPicker = const FlCountryCodePicker();
  late CountryCode countryCode;
  @override
  void initState() {
    super.initState();
    countryCode = countryPicker.countryCodes.firstWhere(
      (element) => element.name == "United Kingdom",
    );
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background bottom image
          Positioned.fill(
            child: Image.asset("assets/img/sign_in_btm.png", fit: BoxFit.cover),
          ),

          // Top image
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              "assets/img/sign_in_top.png",
              width: media.width,
            ),
          ),

          // Main content
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: media.width * 1.2),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Text(
                          "Get your groceries\nwith nectar",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                            color: Colors.black, // Change if you use TColor
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        TextField(
                          controller: txtMobile,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            prefixIcon: GestureDetector(
                              onTap: () async {
                                final code = await countryPicker.showPicker(
                                  context: context,
                                );
                                if (code != null) {
                                  countryCode = code;
                                  if (mounted) {
                                    setState(() {});
                                  }
                                }
                              },

                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(right: 8),
                                    width: 35,
                                    height: 35,
                                    child: countryCode.flagImage(),
                                  ),

                                  Text(
                                    countryCode.dialCode,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color:
                                          Colors
                                              .black, // Change if you use TColor
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                ],
                              ),
                            ),

                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            hintText: "Mobile Number",
                            hintStyle: TextStyle(
                              color: TColor.placeholder,
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Container(
                          width: double.maxFinite,
                          height: 1,
                          color: const Color(0xffE2E2E2),
                        ),
                      ],
                    ),
                  ),

                  const Text(
                    "Or connect with social media",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color:
                          Colors.grey, // Change if using TColor.secondaryText
                    ),
                  ),

                  const SizedBox(height: 40),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: RoundIconButton(
                      title: "Continue with Google",
                      icon: "assets/img/google_logo.png",
                      bgColor: const Color(0xff5383EC),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const VerificationView(),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 10),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: RoundIconButton(
                      title: "Continue with Facebook",
                      icon: "assets/img/fb_logo.png",
                      bgColor: const Color(0xff4A66AC),
                      onPressed: () {},
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
