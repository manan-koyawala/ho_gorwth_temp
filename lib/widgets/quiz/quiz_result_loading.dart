import 'package:lottie/lottie.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class QuizResultLoading extends StatelessWidget with utils, text_with_button {
  const QuizResultLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
            height: getScreenHeight(context) * .5,
            child: Lottie.asset(CustomImages.quiz_result_loading)),
      ],
    );
  }
}
