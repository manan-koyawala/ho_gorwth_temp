import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class TextFieldTitle extends StatelessWidget with text_with_button {
  const TextFieldTitle(
      {super.key,
      required this.label,
      this.isMendatory = true,
      this.isVerified = false});

  final String label;
  final bool isMendatory;
  final bool isVerified;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Row(
          children: [
            text(
              text: label,
              fontSize: 16,
              textColor: theme.focusColor,
            ),
            isMendatory
                ? text(
                    text: "*",
                    fontSize: 18,
                    textColor: Colors.red,
                  )
                : SizedBox(),
            isVerified ? Verified() : SizedBox(),
          ],
        ),
      ],
    );
  }
}
