import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify/data/common/widgets/button/basic_app_button.dart';
import 'package:spotify/data/core/configs/assets/app_images.dart';
import 'package:spotify/data/core/configs/assets/app_vectors.dart';
import 'package:spotify/data/core/configs/theme/app_colors.dart';
import 'package:spotify/presentation/choose_mode/pages/choose_mode.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 40, horizontal: 40),
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(AppImages.introBg),
              ),
            ),
          ),
          // Background
          // Content
          Container(color: Colors.black.withOpacity(0.15)),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 40, horizontal: 40),
            child: Column(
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
                  "Enjoy Music",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 21),
                Text(
                  "Enjoy Music Enjoy Music Enjoy Music Enjoy Music Enjoy Music Enjoy Music Enjoy Music Enjoy Music Enjoy Music Enjoy Music Enjoy Music ",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: AppColors.darkGray,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                BasicAppButton(
                  onPressed: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) =>
                            const ChooseModePage(),
                      ),
                    ),
                  },
                  title: "Get Started",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
