import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class CheckBoxWidget extends StatelessWidget with utils {
  const CheckBoxWidget({super.key, required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 20,
      width: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: isSelected ? theme.hintColor : theme.canvasColor,
          border: Border.all(
            color: isSelected ? theme.hintColor : theme.cardColor,
          ),
          borderRadius: radius(0)),
      child: isSelected
          ? Center(
              child: Icon(
                Icons.check,
                color: CustomColors.appWhite,
                size: 18,
              ),
            )
          : null,
    );
  }
}
