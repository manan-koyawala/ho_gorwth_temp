import 'package:shimmer/shimmer.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class ProductShimmerView extends StatelessWidget with text_with_button, utils {
  const ProductShimmerView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color shimmerColor = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.blackShadow;
    Color itemColor = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.imageBlendColor;
    Color effect = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.appWhite;
    return Container(
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: shimmerColor,
        borderRadius: radius(10),
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: effect,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              width: getScreenWidth(context) * .6,
              decoration: BoxDecoration(
                borderRadius: radius(10),
                color: itemColor,
              ),
            ),
            sizeH(5),
            CP(
              h: 10,
              v: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 20,
                    width: 120,
                    color: itemColor,
                  ),
                  sizeH(5),
                  Container(
                    height: 12,
                    width: 80,
                    color: itemColor,
                  ),
                  sizeH(5),
                  Row(
                    children: [
                      Container(
                        width: 80,
                        height: 20,
                        color: itemColor,
                      ),
                      sizeW(5),
                      Container(
                        width: 40,
                        height: 20,
                        color: itemColor,
                      ),
                    ],
                  ),
                  sizeH(5),
                  Container(
                    height: 18,
                    width: 100,
                    color: itemColor,
                  ),
                  sizeH(5),
                  Container(
                    width: 80,
                    height: 18,
                    color: itemColor,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
