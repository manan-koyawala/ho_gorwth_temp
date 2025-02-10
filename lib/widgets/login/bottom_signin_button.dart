import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class BottomAuthButton extends StatelessWidget with text_with_button, utils {
  const BottomAuthButton({
    super.key,
    required this.onTap,
    required this.title,
    required this.button_title,
  });
  final VoidCallback onTap;
  final String title;
  final String button_title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      color: theme.canvasColor,
      height: 50,
      width: getScreenWidth(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          text(text: title, fontSize: 14, textColor: theme.cardColor),
          sizeW(5),
          InkWell(
            onTap: onTap,
            child: text(
              text: button_title,
              fontSize: 14,
              fontWeight: 7,
              textColor: CustomColors.primaryColor,
            ),
          )
        ],
      ),
    );
  }
}
