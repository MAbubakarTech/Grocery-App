import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:groceryapp/common_widget/round_button.dart';
import 'package:groceryapp/view/login/sign_in_view.dart';

class WelcomeView extends StatefulWidget {
  const WelcomeView({super.key});

  @override
  State<WelcomeView> createState() => _WelcomeViewState();
}

class _WelcomeViewState extends State<WelcomeView> {
  @override
  void initState() {

    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Image.asset(
            "assets/img/Welcome.png",
            width: media.width,
            height: media.height,
            fit: BoxFit.cover,
          ),

          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,

              children: [
                Image.asset("assets/img/logo_app.png", width: 60, height: 60),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "  Welcome\nto our Store ",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Get your groceries in as fast as one hour",
                      style: TextStyle(
                        color: Color(0xffFCFCFC),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: RoundButton(
                    title: "Get Started",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignInView(),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 46),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
