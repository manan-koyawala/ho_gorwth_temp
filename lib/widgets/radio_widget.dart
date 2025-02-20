import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class RadioWidget extends StatelessWidget with utils {
  const RadioWidget({super.key, required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 20,
      width: 20,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
          color: theme.canvasColor,
          border: Border.all(
              color: isSelected ? theme.hintColor : theme.cardColor, width: 2),
          borderRadius: radius(20)),
      child: isSelected
          ? Container(
              height: 20,
              width: 20,
              decoration: BoxDecoration(
                  color: theme.hintColor, borderRadius: radius(20)),
            )
          : null,
    );
  }
}
