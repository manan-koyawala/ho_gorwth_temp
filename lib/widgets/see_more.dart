import 'package:readmore/readmore.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class SeeMoreText extends StatelessWidget with text_with_button, utils {
  final IconData icon;
  final String label;
  final double? iconSize;
  final int? trimLength;
  final bool? oneItem; // if true then it will not show see-more
  const SeeMoreText(
      {super.key,
      required this.icon,
      required this.label,
      this.iconSize,
      this.trimLength,
      this.oneItem});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(
          icon,
          color: theme.focusColor,
          size: iconSize ?? 18,
        ),
        sizeW(5),
        Expanded(
          child: ReadMoreText(
            label,
            trimMode: TrimMode.Length,
            trimLength: trimLength ?? 7,
            style: TextStyle(
              fontSize: 13,
              color: theme.focusColor,
            ),
            // isExpandable: false,
            colorClickableText: theme.primaryColor,
            trimCollapsedText: ' ${CustomStrings.see_more}',
            trimExpandedText: ' ${CustomStrings.see_less}',
            delimiter: "",

            delimiterStyle: TextStyle(color: theme.focusColor),
            lessStyle:
                TextStyle(color: theme.hintColor, fontWeight: FontWeight.w900),
            moreStyle: TextStyle(
                color: theme.hintColor,
                fontWeight: FontWeight.w900,
                fontSize: oneItem == true ? 0 : null),
          ),
        ),
      ],
    );
  }
}
