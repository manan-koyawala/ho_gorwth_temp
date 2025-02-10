import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class SignInScreen extends StatelessWidget
    with text_with_button, utils, formField {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
                child: CustomScroll(
              child: Container(
                width: getScreenWidth(context),
                color: theme.canvasColor,
                child: CP(
                  h: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      sizeH(35),
                      SizedBox(
                          height: getScreenHeight(context) / 6,
                          width: getScreenWidth(context),
                          child: Placeholder()),
                      sizeH25(),
                      text(
                          text: CustomStrings.sign_in_title,
                          fontSize: 24,
                          fontWeight: 7,
                          textColor: theme.cardColor,
                          textAlign: TextAlign.center),
                      sizeH25(),
                      textFormField(
                          context: context,
                          hintText: CustomStrings.email,
                          funValidate: (val) => Validator.validateEmail(val),
                          isborder: false,
                          fieldColor: theme.cardColor,
                          onClickColor: theme.cardColor),
                      sizeH25(),
                      simpleButton(
                          backgroundColor: CustomColors.primaryColor,
                          onTap: () {
                            Navigation.pushNamedReplacement(dashboardScreen);
                          },
                          prefixIcon: Icon(
                            Icons.email,
                            size: 20,
                            color: theme.splashColor,
                          ),
                          prefixIconGap: 5,
                          title: text(
                              text: CustomStrings.login_with_email,
                              fontSize: 18,
                              fontWeight: 7,
                              textColor: theme.splashColor)),
                      sizeH25(),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 2,
                              width: double.infinity,
                              color: theme.cardColor,
                            ),
                          ),
                          sizeW(10),
                          text(
                              text: CustomStrings.sign_in_options,
                              fontSize: 14,
                              textColor: theme.cardColor),
                          sizeW(10),
                          Expanded(
                            child: Container(
                              height: 2,
                              width: double.infinity,
                              color: theme.cardColor,
                            ),
                          ),
                        ],
                      ),
                      sizeH25(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          LoginOptions(
                              onTap: () {},
                              image_url: CustomImages.auth_with_google),
                          LoginOptions(
                              onTap: () {},
                              image_url: getThemeMode(context)
                                  ? CustomImages.auth_with_apple_light
                                  : CustomImages.auth_with_apple_dark),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            )),
            BottomAuthButton(
              onTap: () {
                Navigation.pushNamed(signUpScreen);
              },
              title: CustomStrings.no_account,
              button_title: CustomStrings.sign_up,
            )
          ],
        ),
      ),
    );
  }
}
