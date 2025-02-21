import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class SplashScreen extends StatelessWidget with utils {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<SplashScreenCubit, bool>(
      bloc: context.read<SplashScreenCubit>()..checkUserIsLoggedIn(),
      builder: (context, state) {
        return Scaffold(
            backgroundColor: theme.canvasColor,
            body: Container(
              color: theme.canvasColor,
              child: Stack(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                          child: SizedBox(
                        width: getScreenWidth(context) * .6,
                        child: Image.asset(
                          theme.brightness == Brightness.light
                              ? CustomImages.app_logo_dark
                              : CustomImages.app_logo_light,
                        ),
                      )),
                    ],
                  ),
                ],
              ),
            ));
      },
    );
  }
}
