import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class SignUpScreen extends StatelessWidget
    with text_with_button, utils, formField {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
                child: Container(
              width: getScreenWidth(context),
              color: theme.canvasColor,
              child: CP(
                h: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AppBarCancel(),
                    SizedBox(
                        height: getScreenHeight(context) / 6,
                        width: getScreenWidth(context),
                        child: Placeholder()),
                    sizeH25(),
                    text(
                        text: CustomStrings.sign_up_title,
                        fontSize: 24,
                        fontWeight: 7,
                        textColor: theme.cardColor,
                        textAlign: TextAlign.center),
                    sizeH25(),
                    Row(
                      children: [
                        Checkbox(
                          value: false,
                          onChanged: (val) {},
                          activeColor: theme.cardColor,
                        ),
                        Expanded(
                          child: text(
                              text: CustomStrings.offers,
                              fontSize: 12,
                              softWrap: true,
                              textColor: theme.cardColor),
                        )
                      ],
                    ),
                    sizeH25(),
                    simpleButton(
                        backgroundColor: theme.hintColor,
                        onTap: () {},
                        prefixIcon: Icon(
                          Icons.email,
                          size: 20,
                          color: theme.splashColor,
                        ),
                        prefixIconGap: 5,
                        title: text(
                            text: CustomStrings.sign_up_with_email,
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
                            text: CustomStrings.sign_up_options,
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
            )),
            BottomAuthButton(
              onTap: () {
                Navigation.pushNamedAndRemoveUntil(signInScreen);
              },
              title: CustomStrings.already_have,
              button_title: CustomStrings.sign_in,
            )
          ],
        ),
      ),
    );
  }
}
