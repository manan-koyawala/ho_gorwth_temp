import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class SeeAllButton extends StatelessWidget with text_with_button, utils {
  const SeeAllButton(
      {super.key, this.label, required this.onTap, this.height, this.width});

  final String? label;
  final VoidCallback onTap;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ClickEffect(
      borderRadius: radius(0),
      onTap: onTap,
      child: Container(
        width: width ?? 100,
        height: height ?? 320,
        alignment: Alignment.center,
        child: text(
          text: label ?? "See all",
          fontSize: 18,
          textColor: theme.hoverColor,
          fontWeight: 7,
        ),
      ),
    );
  }
}
