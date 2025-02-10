import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class AccountImage extends StatelessWidget with utils {
  const AccountImage(
      {super.key,
      required this.height,
      required this.showEditIcon,
      this.onTap});
  final double height;
  final bool showEditIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          children: [
            Container(
              height: height,
              width: height,
              decoration: BoxDecoration(
                  borderRadius: radius(height),
                  border: Border.all(
                    color: theme.brightness == Brightness.light
                        ? Colors.grey.shade200
                        : CustomColors.greyDark,
                    width: 5,
                  )),
              child: Icon(
                Icons.person,
                color: theme.brightness == Brightness.light
                    ? Colors.grey.shade200
                    : CustomColors.greyDark,
                size: height - 50,
              ),
            ),
            showEditIcon
                ? Positioned(
                    right: 5,
                    bottom: 5,
                    child: ClickEffect(
                      borderRadius: radius(35),
                      backgroundColor: Colors.white54,
                      onTap: onTap,
                      child: Container(
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                          color: theme.canvasColor,
                          borderRadius: radius(35),
                        ),
                        child: Icon(
                          Icons.image,
                          color: theme.hintColor,
                          size: 18,
                        ),
                      ),
                    ))
                : Container()
          ],
        ),
      ],
    );
  }
}
