import '../../utilities/package_export.dart';

class MoreItems extends StatelessWidget with text_with_button, utils {
  const MoreItems(
      {super.key,
      required this.label,
      required this.onTap,
      required this.icon});
  final String label;
  final VoidCallback onTap;
  final IconData icon;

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
            Icon(
              icon,
              color: theme.cardColor,
            ),
            sizeW(20),
            text(text: label, fontSize: 16, textColor: theme.cardColor)
          ],
        ),
      ),
    );
  }
}
