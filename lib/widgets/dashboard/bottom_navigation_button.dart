import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class BottomNavigationButton extends StatelessWidget
    with text_with_button, utils {
  const BottomNavigationButton(
      {super.key,
      required this.onTap,
      required this.label,
      required this.isOpened,
      required this.iconLight,
      required this.iconDark});
  final VoidCallback onTap;
  final IconData iconLight;
  final IconData iconDark;
  final String label;
  final bool isOpened;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
          color: theme.canvasColor,
          child: Column(
            children: [
              Icon(
                isOpened ? iconDark : iconLight,
                color: isOpened ? theme.hoverColor : theme.focusColor,
                size: 30,
              ),
              sizeH(5),
              text(
                  text: label,
                  fontSize: 11,
                  textColor: isOpened ? theme.hoverColor : theme.focusColor,
                  fontWeight: isOpened ? 5 : 1)
            ],
          ),
        ),
      ),
    );
  }
}
