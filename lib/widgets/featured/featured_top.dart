import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class FeaturedTop extends StatelessWidget with text_with_button, utils {
  const FeaturedTop({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(
          text: CustomStrings.featured_screen_title,
          fontSize: 35,
          fontWeight: 7,
          textColor: theme.cardColor,
          fontFamily: Fonts.header,
        ),
        sizeH10(),
        text(
          text: CustomStrings.featured_screen_body,
          fontSize: 15,
          textColor: theme.cardColor,
        ),
      ],
    );
  }
}
