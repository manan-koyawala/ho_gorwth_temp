import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class AddToCart extends StatelessWidget with text_with_button, utils {
  const AddToCart(
      {super.key, required this.onTap, this.label, this.borderRadius});

  final VoidCallback onTap;
  final String? label;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return simpleButton(
      borderRadius: borderRadius,
      onTap: onTap,
      backgroundColor: theme.canvasColor,
      border: Border.all(color: theme.cardColor, width: 2),
      title: text(
        text: label ?? "Add to Cart",
        fontSize: 15,
        textColor: theme.cardColor,
        fontWeight: 7,
      ),
    );
  }
}
