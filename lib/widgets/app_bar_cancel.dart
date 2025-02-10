import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class AppBarCancel extends StatelessWidget {
  const AppBarCancel({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              Navigation.pop();
            },
            child: CP(
              v: 10,
              child: Image.asset(
                getThemeMode(context)
                    ? CustomImages.icon_cancel_light
                    : CustomImages.icon_cancel_dark,
                height: 22,
              ),
            ),
          )
        ],
      ),
    );
  }
}
