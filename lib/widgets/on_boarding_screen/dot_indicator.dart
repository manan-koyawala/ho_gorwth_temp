import 'package:dots_indicator/dots_indicator.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class DotIndicator extends StatelessWidget with text_with_button, utils {
  const DotIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Positioned(
      bottom: getScreenHeight(context) * .32,
      child: BlocBuilder<DotIndicatorCubit, int>(
        builder: (context, state) {
          return DotsIndicator(
            dotsCount: 3,
            position: state,
            decorator: DotsDecorator(
              color: theme.shadowColor, // Inactive color
              activeColor: theme.cardColor,
            ),
          );
        },
      ),
    );
  }
}
