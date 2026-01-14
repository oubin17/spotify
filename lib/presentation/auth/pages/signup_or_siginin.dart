import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify/data/common/widgets/button/basic_app_button.dart';
import 'package:spotify/data/core/configs/assets/app_vectors.dart';
import 'package:spotify/data/core/configs/theme/app_colors.dart';

class SignupOrSigninPage extends StatelessWidget {
  const SignupOrSigninPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.topRight,
        children: [
          Align(
            alignment: AlignmentGeometry.topRight,
            child: SvgPicture.asset(AppVectors.authUp, width: 200),
          ),
          Align(
            alignment: AlignmentGeometry.bottomLeft,
            child: SvgPicture.asset(AppVectors.authUp, width: 200),
          ),
          Align(
            alignment: AlignmentGeometry.center,
            child: Padding(
              padding: const EdgeInsetsGeometry.symmetric(
                horizontal: 20,
                vertical: 20,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(AppVectors.logo, width: 200),
                  SizedBox(height: 55),
                  Text(
                    "Enjoy Listening To Music",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 21),
                  Text(
                    "Enjoy Listening To Music,Enjoy Listening To Music,Enjoy Listening To Music",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.gray,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: BasicAppButton(
                          onPressed: () => {},
                          title: 'Register',
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        flex: 1,
                        child: TextButton(
                          onPressed: () => {},
                          child: Text(
                            "Sign In",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
