import '../../utilities/package_export.dart';
import 'package:flutter_html/flutter_html.dart';

class Description extends StatelessWidget with text_with_button, utils {
  const Description({super.key, required this.description});

  final String description;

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
        // text(
        //   text: description,
        //   fontSize: 14,
        //   textColor: theme.focusColor,
        // ),
        Html(
          data: description,
        )
      ],
    );
  }
}
