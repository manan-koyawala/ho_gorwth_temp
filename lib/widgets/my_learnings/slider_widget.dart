import 'package:udemy_x_ho_growth/utilities/Slider_Tab.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class SliderWidget extends StatelessWidget {
  const SliderWidget({super.key, required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocListener<SliderCubit, int>(
      listener: (context, state) {
        pageController.animateToPage(
          state,
          duration: Duration(milliseconds: 300), // You can adjust the duration
          curve: Curves.easeInOut,
        );
      },
      child: BlocBuilder<SliderCubit, int>(
        builder: (context, state) {
          return Row(
            children: [
              SliderTab(
                onTap: () {
                  context.read<SliderCubit>().changeIndicator(0);
                },
                label: CustomStrings.lecturesL,
                slider: state == 0,
                activeColor: theme.hintColor,
                inActiveColor: theme.canvasColor,
                activeTextColor: theme.cardColor,
                inActiveTextColor: theme.focusColor,
              ),
              SliderTab(
                onTap: () {
                  context.read<SliderCubit>().changeIndicator(1);
                },
                label: CustomStrings.more,
                slider: state == 1,
                activeColor: theme.hintColor,
                inActiveColor: theme.canvasColor,
                activeTextColor: theme.cardColor,
                inActiveTextColor: theme.focusColor,
              ),
            ],
          );
        },
      ),
    );
  }
}
