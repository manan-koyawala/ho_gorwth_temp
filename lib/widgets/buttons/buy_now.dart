import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class ThemeButton extends StatelessWidget with text_with_button, utils {
  const ThemeButton(
      {super.key,
      required this.onTap,
      this.label,
      this.h,
      this.w,
      this.fontSize,
      this.borderRadius});
  final VoidCallback onTap;
  final String? label;
  final double? h;
  final double? w;
  final double? fontSize;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    return simpleButton(
      height: h,
      width: w,
      onTap: onTap,
      borderRadius: borderRadius,
      backgroundColor: CustomColors.primaryColor,
      title: text(
        text: label ?? CustomStrings.buy_now,
        fontSize: fontSize ?? 18,
        textColor: black,
        fontWeight: 7,
      ),
    );
  }
}
