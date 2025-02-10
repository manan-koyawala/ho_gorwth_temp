import 'student_rating_bar.dart';
import '../product/rating_bar.dart';
import '../buttons/add_to_cart.dart';
import '../../utilities/PackageConstants.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class StudentFeedback extends StatelessWidget with text_with_button, utils {
  const StudentFeedback({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(
            text: CustomStrings.header_student_feedback,
            fontSize: 20,
            fontWeight: 7,
            textColor: theme.cardColor),
        sizeH10(),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            text(
                text: "4.2",
                fontSize: 28,
                fontWeight: 7,
                textColor: theme.cardColor),
            sizeW10(),
            CP(
              v: 6,
              child: text(
                  text: CustomStrings.course_rating,
                  fontSize: 14,
                  textColor: theme.focusColor),
            ),
          ],
        ),
        sizeH(5),
        StudentRatingBar(rating: 5, percentage: "46"),
        StudentRatingBar(rating: 4, percentage: "36"),
        StudentRatingBar(rating: 3, percentage: "12"),
        StudentRatingBar(rating: 2, percentage: "4  "),
        StudentRatingBar(rating: 1, percentage: "2  "),
        sizeH(5),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            text(
                text: "Poornima Mallikarjun Wali",
                fontSize: 16,
                fontWeight: 7,
                textColor: theme.cardColor),
            sizeH(5),
            Row(
              children: [
                MyRatingBar(
                  showRating: false,
                  rating: 4,
                  onRatingUpdate: (p0) {},
                ),
                sizeW10(),
                text(
                  text: "2 months ago",
                  fontSize: 10,
                  textColor: theme.focusColor,
                )
              ],
            ),
            sizeH10(),
            text(
              text: "Thank you...",
              fontSize: 14,
              textColor: theme.cardColor,
            )
          ],
        ),
        sizeH25(),
        AddToCart(
          onTap: () {},
          label: CustomStrings.see_more_reviews,
        )
      ],
    );
  }
}
