import 'package:flutter_svg/svg.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class NoInternetRetry extends StatelessWidget with utils, text_with_button {
  const NoInternetRetry({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            theme.brightness == Brightness.light
                ? CustomImages.no_internet_light
                : CustomImages.no_internet_dark,
            height: getScreenHeight(context) * .25,
          ),
          sizeH25(),
          text(
            text: CustomStrings.no_internet,
            fontSize: 20,
            textColor: theme.cardColor,
            fontWeight: 7,
          ),
          sizeH25(),
          ThemeButton(
            onTap: onTap,
            label: CustomStrings.retry,
            h: 50,
            borderRadius: 20,
            w: 150,
          )
        ],
      ),
    );
  }
}
