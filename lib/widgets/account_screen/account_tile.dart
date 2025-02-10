import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class AccountTile extends StatelessWidget with text_with_button {
  const AccountTile({super.key, required this.label});

  final String label;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CP(
      v: 10,
      h: 16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          text(
            text: label,
            fontSize: 14,
            textColor: theme.focusColor,
          ),
        ],
      ),
    );
  }
}
