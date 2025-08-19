import 'package:expenz_app/constants/colors.dart';
import 'package:expenz_app/data/onboarding_data.dart';
import 'package:expenz_app/screens/onboarding/front_page.dart';
import 'package:expenz_app/screens/onboarding/shared_onboarding_screen.dart';
import 'package:expenz_app/screens/user_data_screen.dart';
import 'package:expenz_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

  final PageController __controller = PageController();
  bool showDetailsPage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
            
                //Onboarding Screens
                PageView(
                  controller: __controller,
                  onPageChanged: (index) {
                    setState(() {
                      showDetailsPage = index == 3;
                    });
                  },
                  children: [
                    FrontPage(),
                    SharedOnboardingScreen(title: OnboardingData.onboardingDataList[0].title, imagePath: OnboardingData.onboardingDataList[0].imagepath, description: OnboardingData.onboardingDataList[0].description),
                     SharedOnboardingScreen(title: OnboardingData.onboardingDataList[1].title, imagePath: OnboardingData.onboardingDataList[1].imagepath, description: OnboardingData.onboardingDataList[1].description),
                     SharedOnboardingScreen(title: OnboardingData.onboardingDataList[2].title, imagePath: OnboardingData.onboardingDataList[2].imagepath, description: OnboardingData.onboardingDataList[2].description),
                                                 
                  ],
                ),
                //Page dot indicator

                Container(
                  alignment: Alignment(0, 0.75),
                  child: SmoothPageIndicator(
                    controller: __controller,
                     count: 4,
                     effect: WormEffect(
                      activeDotColor: kMainColor,
                      dotColor: kLightGrey,
                     ),
                    ),
                ),

                //Navigation button
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: !showDetailsPage ? GestureDetector(
                      onTap: () {
                        __controller.animateToPage(
                          __controller.page!.toInt() + 1, 
                          duration: Duration(milliseconds: 400), 
                          curve: Curves.easeInOut,
                          );
                      },
                      child: CustomButton(
                        buttonName: showDetailsPage ? "Get Started" : "Next", 
                        buttonColor: kMainColor
                        )
                        )
                        : GestureDetector(
                      onTap: () {
                        //Navigate to the User data Screen
                        Navigator.push(
                          context,
                         MaterialPageRoute(
                          builder: (context) => UserDataScreen(),
                        ),
                        );
                      },
                      child: CustomButton(
                        buttonName: showDetailsPage ? "Get Started" : "Next", 
                        buttonColor: kMainColor
                        )
                        ),
                  ),
                ),
              ],

            ),
          )
        ],
      ),
    );
  }
}