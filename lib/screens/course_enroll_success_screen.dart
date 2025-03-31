import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class CourseEnrollSuccessScreen extends StatelessWidget
    with utils, text_with_button {
  const CourseEnrollSuccessScreen({super.key, required this.courseName});

  final String courseName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
        child: PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: CP(
          h: 16,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                CupertinoIcons.checkmark_alt_circle,
                size: 120,
                color: theme.hintColor,
              ),
              sizeH25(),
              text(
                  text: CustomStrings.enroll_success,
                  fontSize: 30,
                  textColor: theme.cardColor,
                  fontWeight: 7),
              sizeH10(),
              CP(
                h: 16,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    text(
                      text: '${CustomStrings.enroll_success_message} ',
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      fontSize: 16,
                      textColor: theme.focusColor,
                    ),
                    sizeH10(),
                    text(
                      text: courseName,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      fontSize: 16,
                      textColor: theme.cardColor,
                      fontWeight: 5,
                    ),
                  ],
                ),
              ),
              sizeH25(),
              sizeH25(),
              ThemeButton(
                onTap: () {
                  CommonSharedPreferences.setShowMyLearning(true);
                  Navigation.pushNamedAndRemoveUntil(dashboardScreen);
                  printDebug(
                      ">>> ${CommonSharedPreferences.getShowMyLearning()}");
                },
                borderRadius: 10,
                label: CustomStrings.continue_learning,
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
