import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class FilterRadio extends StatelessWidget with text_with_button, utils {
  FilterRadio(
      {super.key,
      required this.value,
      required this.currentVal,
      required this.onTap});
  double h = 20;
  final String value;
  final String currentVal;
  final Function(String val) onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CP(
      v: 5,
      child: inkWell(
        onTap: () => onTap(value),
        child: Row(
          children: [
            Container(
              height: h,
              width: h,
              decoration: BoxDecoration(
                  border: Border.all(
                      color: value == currentVal
                          ? CustomColors.primaryColor
                          : CustomColors.borderColor,
                      width: value == currentVal ? 4 : 1),
                  borderRadius: radius(h)),
            ),
            sizeW10(),
            text(text: value, fontSize: 18, textColor: theme.cardColor)
          ],
        ),
      ),
    );
  }
}
