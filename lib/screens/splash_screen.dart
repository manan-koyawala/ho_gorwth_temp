import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/controllers/cubit/splash_cubit.dart';

class SplashScreen extends StatelessWidget with utils {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashScreenCubit, bool>(
      bloc: context.read<SplashScreenCubit>()..checkUserIsLoggedIn(),
      builder: (context, state) {
        return Scaffold(
            body: Container(
          color: Colors.white,
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                      child: SizedBox(
                    width: getScreenWidth(context) * .6,
                    child: Image.asset(
                      CustomImages.app_log,
                    ),
                  )),
                ],
              ),
              // Positioned(
              //   top: 50,
              //   left: 50,
              //   child: SizedBox(
              //     width: getScreenWidth(context) * .2,
              //     child: Image.asset(Assets.splash_frame1),
              //   ),
              // ),
              // Positioned(
              //   top: 150,
              //   left: 200,
              //   child: SizedBox(
              //     width: getScreenWidth(context) * .2,
              //     child: Image.asset(Assets.splash_frame2),
              //   ),
              // ),
              // Positioned(
              //   top: 50,
              //   left: 50,
              //   child: SizedBox(
              //     width: getScreenWidth(context) * .2,
              //     child: Image.asset(Assets.splash_frame3),
              //   ),
              // ),
              // Positioned(
              //   top: 50,
              //   left: 50,
              //   child: SizedBox(
              //     width: getScreenWidth(context) * .2,
              //     child: Image.asset(Assets.splash_frame4),
              //   ),
              // ),
              // Positioned(
              //   top: 50,
              //   left: 50,
              //   child: SizedBox(
              //     width: getScreenWidth(context) * .2,
              //     child: Image.asset(Assets.splash_frame5),
              //   ),
              // ),
              // Positioned(
              //   top: 50,
              //   left: 50,
              //   child: SizedBox(
              //     width: getScreenWidth(context) * .2,
              //     child: Image.asset(Assets.splash_frame6),
              //   ),
              // ),
              // Positioned(
              //   top: 50,
              //   left: 50,
              //   child: SizedBox(
              //     width: getScreenWidth(context) * .2,
              //     child: Image.asset(Assets.splash_frame7),
              //   ),
              // ),
            ],
          ),
        ));
      },
    );
  }
}
