import 'package:udemy_x_ho_growth/routes/routes.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';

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
                Navigation.pushNamed(dashboardScreen);
              },
              backgroundColor: theme.hintColor,
              title: text(
                text: CustomStrings.browse,
                fontSize: 18,
                fontWeight: 7,
                textColor: theme.splashColor,
              ),
            ),
          ),
          Expanded(
            child: simpleButton(
                height: 50,
                onTap: () {
                  Navigation.pushNamed(signInScreen);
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
