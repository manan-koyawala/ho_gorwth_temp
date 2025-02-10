import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class Body extends StatelessWidget with text_with_button, utils {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      color: theme.hintColor,
      width: getScreenWidth(context),
      height: 65,
      alignment: Alignment.center,
      child: Row(
        children: [
          Expanded(
            child: simpleButton(
                height: 50,
                onTap: () {
                  CommonSharedPreferences.setIntro(true);
                  Navigation.pushNamedReplacement(signInScreen);
                },
                backgroundColor: theme.hintColor,
                title: text(
                  text: CustomStrings.sign_in,
                  fontSize: 18,
                  fontWeight: 7,
                  textColor: theme.splashColor,
                )),
          ),
        ],
      ),
    );
  }
}
