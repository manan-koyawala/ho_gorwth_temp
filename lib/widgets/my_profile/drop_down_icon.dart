import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class DropDownIcon extends StatelessWidget with text_with_button {
  const DropDownIcon({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return inkWell(
      onTap: onTap,
      child: Icon(
        Icons.keyboard_arrow_down_sharp,
        color: theme.hintColor,
        size: 28,
      ),
    );
  }
}
