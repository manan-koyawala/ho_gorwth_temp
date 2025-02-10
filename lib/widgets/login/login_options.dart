import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class LoginOptions extends StatelessWidget {
  const LoginOptions({
    super.key,
    required this.onTap,
    required this.image_url,
  });
  final VoidCallback onTap;
  final String image_url;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 30,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
            color: transparent,
            border: Border.all(color: theme.cardColor, width: 1.5)),
        child: Center(
          child: Image.asset(
            image_url,
            height: 17,
            width: 17,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
