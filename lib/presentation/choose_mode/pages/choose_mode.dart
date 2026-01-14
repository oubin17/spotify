import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify/data/common/widgets/button/basic_app_button.dart';
import 'package:spotify/data/core/configs/assets/app_images.dart';
import 'package:spotify/data/core/configs/assets/app_vectors.dart';
import 'package:spotify/data/core/configs/theme/app_colors.dart';
import 'package:spotify/presentation/auth/pages/signup_or_siginin.dart';

class ChooseModePage extends StatelessWidget {
  const ChooseModePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(AppImages.chooseModeBg),
              ),
            ),
          ),
          // Background
          // Content
          Container(color: Colors.black.withOpacity(0.15)),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 40, horizontal: 40),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.start,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    AppVectors.logo,
                    width: 200,
                    // height: 100,
                  ),
                ),
                Spacer(),
                Text(
                  "Choose Mode",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 21),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.dark_mode, size: 80),
                        SizedBox(height: 15),
                        Text(
                          "Dark Mode",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 17,
                            color: AppColors.lightGray,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.light_mode, size: 80),
                        SizedBox(height: 15),
                        Text(
                          "Light Mode",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 17,
                            color: AppColors.lightGray,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20),
                BasicAppButton(
                  onPressed: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) =>
                            const SignupOrSigninPage(),
                      ),
                    ),
                  },
                  title: "Continue",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
