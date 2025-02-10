import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class Verified extends StatelessWidget with text_with_button, utils {
  const Verified({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        sizeW10(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
              color: theme.brightness == Brightness.light
                  ? Colors.grey.shade200
                  : CustomColors.greyDark,
              borderRadius: radius(50)),
          child: Row(
            children: [
              Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 16,
              ),
              sizeW(5),
              text(
                text: CustomStrings.verified,
                fontSize: 12,
                fontWeight: 5,
                textColor: theme.cardColor,
              ),
              sizeW(5)
            ],
          ),
        )
      ],
    );
  }
}
