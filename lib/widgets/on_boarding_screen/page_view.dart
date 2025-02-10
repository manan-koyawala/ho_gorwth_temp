import 'package:udemy_x_ho_growth/models/pages.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class PageViewWidget extends StatelessWidget with text_with_button, utils {
  const PageViewWidget({super.key, required this.pages});
  final List<Pages> pages;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PageView.builder(
      onPageChanged: (value) {
        context.read<DotIndicatorCubit>().changeIndicator(value);
      },
      itemCount: pages.length,
      itemBuilder: (context, index) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
                height: getScreenHeight(context) / 5,
                child: Image.asset(pages[index].image)),
            Column(
              children: [
                text(
                  text: pages[index].title,
                  fontSize: 24,
                  textColor: theme.cardColor,
                  textAlign: TextAlign.center,
                  fontWeight: 9,
                  fontFamily: Fonts.header,
                ),
                sizeH25(),
                text(
                  text: pages[index].body,
                  fontSize: 16,
                  textColor: theme.cardColor,
                  textAlign: TextAlign.center,
                ),
              ],
            )
          ],
        );
      },
    );
  }
}
