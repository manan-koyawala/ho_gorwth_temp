import 'package:shimmer/shimmer.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class CategoriesShimmer extends StatelessWidget with utils {
  const CategoriesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color effect = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.appWhite;
    Color itemColor = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.imageBlendColor;
    return SizedBox(
        height: 34,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 5,
          itemBuilder: (context, index) {
            return Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: effect,
              child: Container(
                width: 100,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: itemColor,
                  borderRadius: radius(50),
                ),
              ),
            );
          },
        ));
  }
}
