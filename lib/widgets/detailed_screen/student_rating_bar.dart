import '../product/rating_bar.dart';
import '../../utilities/package_export.dart';
import '../../utilities/PackageConstants.dart';
import 'package:percent_indicator/percent_indicator.dart';

class StudentRatingBar extends StatelessWidget with text_with_button, utils {
  const StudentRatingBar(
      {super.key, required this.rating, required this.percentage});
  final double rating;
  final String percentage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: transparent, width: 2),
        color: theme.canvasColor,
      ),
      child: Margin(
        margin: const EdgeInsets.only(bottom: 10),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: transparent, width: 0),
            color: theme.canvasColor,
          ),
          child: Row(
            children: [
              Expanded(
                child: LinearPercentIndicator(
                  padding: const EdgeInsets.all(0),
                  lineHeight: 20,
                  // fillColor: Colors.blue,
                  percent: int.parse(percentage) / 100,
                  backgroundColor: theme.canvasColor,
                  progressColor: Colors.grey.shade300,
                ),
              ),
              sizeW(10),
              MyRatingBar(
                rating: rating,
                onRatingUpdate: (p0) {},
                showRating: false,
              ),
              sizeW(5),
              text(
                text: "$percentage%",
                fontSize: 12,
                textColor: theme.focusColor,
              )
            ],
          ),
        ),
      ),
    );
  }
}
