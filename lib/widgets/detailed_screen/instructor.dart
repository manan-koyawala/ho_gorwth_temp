import '../buttons/add_to_cart.dart';
import '../../utilities/package_export.dart';

class Instructor extends StatelessWidget with text_with_button, utils {
  const Instructor({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(
            text: "Instructor",
            fontSize: 20,
            fontWeight: 5,
            textColor: theme.cardColor),
        sizeH(5),
        text(
          text: "Chris Converse",
          fontSize: 16,
          textColor: theme.cardColor,
          fontWeight: 5,
        ),
        text(
          text: "Designer and Developer at Codify Design Studio",
          fontSize: 16,
          textColor: theme.focusColor,
        ),
        sizeH(5),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: theme.focusColor,
                borderRadius: radius(80),
              ),
            ),
            sizeW(15),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.start,
              children: [
                sizeH(5),
                text(
                  text: "4.4 Instructor rating",
                  fontSize: 14,
                  textColor: theme.cardColor,
                ),
                text(
                  text: "2991 Reviews",
                  fontSize: 14,
                  textColor: theme.cardColor,
                ),
                text(
                  text: "65219 Students",
                  fontSize: 14,
                  textColor: theme.cardColor,
                ),
                text(
                  text: "11 Courses",
                  fontSize: 14,
                  textColor: theme.cardColor,
                ),
              ],
            ))
          ],
        ),
        sizeH(15),
        text(
            text:
                "Other description about instructor ... .. . . . . . . .. . . . . f f ff f f f ff f f f ",
            fontSize: 14,
            textColor: theme.cardColor),
        sizeH(15),
        AddToCart(
          onTap: () {},
          label: "View Profile",
        ),
      ],
    );
  }
}
