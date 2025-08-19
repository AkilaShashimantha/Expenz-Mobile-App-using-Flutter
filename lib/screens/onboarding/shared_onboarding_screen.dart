import 'package:expenz_app/constants/colors.dart';
import 'package:expenz_app/constants/constants.dart';
import 'package:flutter/material.dart';

class SharedOnboardingScreen extends StatelessWidget {
  final String title;
  final String imagePath;
  final String description;
  const SharedOnboardingScreen({super.key, required this.title, required this.imagePath, required this.description});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(kDefaultPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, width: 300, fit: BoxFit.cover,),
          SizedBox(height: 20,),
          Text(
            title,
            style: TextStyle(
              fontSize: 30,
              color:kBlack,
              fontWeight: FontWeight.bold,
      
            ),
          ),
          SizedBox(height: 20,),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: kBlack,
              fontWeight: FontWeight.w100,
            ),
          )
        ],
      ),
    );
  }
}