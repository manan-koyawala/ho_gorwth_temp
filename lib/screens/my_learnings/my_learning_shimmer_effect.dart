import 'package:shimmer/shimmer.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/widgets/categories_shimmer_effect.dart';

class MyLearningScreenShimmerEffect extends StatelessWidget with utils {
  const MyLearningScreenShimmerEffect({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color effect = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.appWhite;
    Color itemColor = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.imageBlendColor;
    return Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: effect,
        child: CP(
          h: 16,
          child: ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              sizeH10(),
              Row(
                children: [
                  Container(
                    height: 35,
                    width: 100,
                    decoration: BoxDecoration(
                        color: itemColor, borderRadius: radius(20)),
                  ),
                ],
              ),
              sizeH25(),
              CategoriesShimmer(),
              sizeH25(),
              Row(
                children: [
                  Container(
                    height: 40,
                    width: 120,
                    decoration: BoxDecoration(
                        color: itemColor, borderRadius: radius(20)),
                  ),
                ],
              ),
              sizeH10(),
              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 50,
                itemBuilder: (context, index) {
                  return CP(
                    v: 10,
                    child: SizedBox(
                      width: getScreenWidth(context),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 70,
                            width: 70,
                            decoration: BoxDecoration(
                              color: itemColor,
                              borderRadius: radius(70),
                            ),
                          ),
                          sizeW10(),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                sizeH10(),
                                Container(
                                  height: 15,
                                  color: itemColor,
                                ),
                                sizeH10(),
                                Container(
                                  height: 15,
                                  color: itemColor,
                                ),
                                sizeH10(),
                                Container(
                                  height: 30,
                                  color: itemColor,
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ));
  }
}
