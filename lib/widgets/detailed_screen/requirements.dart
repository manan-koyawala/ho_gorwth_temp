import '../../utilities/package_export.dart';
import 'package:flutter_html/flutter_html.dart';

class Requirements extends StatelessWidget with text_with_button, utils {
  const Requirements({super.key, required this.requirements});

  final String requirements;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(
          text: CustomStrings.header_requirement,
          fontSize: 20,
          fontWeight: 7,
          textColor: theme.cardColor,
        ),
        sizeH10(),
        Html(data: requirements)
      ],
    );
  }
}
