import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class SubAccountTile extends StatelessWidget with text_with_button {
  const SubAccountTile({super.key, required this.onTap, required this.label});
  final VoidCallback onTap;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ClickEffect(
      onTap: onTap,
      child: CP(
        v: 16,
        h: 16,
        child: Row(
          children: [
            Expanded(
                child: text(
                    text: label, fontSize: 16, textColor: theme.cardColor)),
            Icon(
              Icons.arrow_forward_ios_outlined,
              color: theme.focusColor,
              size: 18,
            )
          ],
        ),
      ),
    );
  }
}
