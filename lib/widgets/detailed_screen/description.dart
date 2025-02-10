import '../../utilities/package_export.dart';

class Description extends StatelessWidget with text_with_button, utils {
  const Description({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(
          text: CustomStrings.header_description,
          fontSize: 20,
          fontWeight: 7,
          textColor: theme.cardColor,
          softWrap: true,
        ),
        sizeH(5),
        text(
          text: "The description will be shown here",
          fontSize: 14,
          textColor: theme.focusColor,
        ),
      ],
    );
  }
}
