import 'package:flutter/material.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_images.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Image.asset(CustomImages.app_log),
    );
  }
}
