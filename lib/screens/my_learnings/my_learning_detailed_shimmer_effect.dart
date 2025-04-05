import 'package:shimmer/shimmer.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class MyLearningDetailsScreenShimmerEffect extends StatelessWidget with utils {
  const MyLearningDetailsScreenShimmerEffect({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color effect = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.appWhite;
    Color itemColor = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.imageBlendColor;
    return Column(
      children: [
        CustomAppBar(
          showBack: true,
        ),
        Expanded(
          child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: effect,
              child: CP(
                h: 16,
                child: ListView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    Container(
                      height: getScreenHeight(context) / 4,
                      width: getScreenWidth(context),
                      color: itemColor,
                    ),
                    sizeH10(),
                    Column(
                      children: [
                        Container(
                          height: 35,
                          decoration: BoxDecoration(
                              color: itemColor, borderRadius: radius(5)),
                        ),
                        sizeH10(),
                        Container(
                          height: 35,
                          decoration: BoxDecoration(
                              color: itemColor, borderRadius: radius(5)),
                        ),
                        sizeH(20),
                        Container(
                          height: 55,
                          decoration: BoxDecoration(
                              color: itemColor, borderRadius: radius(5)),
                        ),
                        sizeH(20),
                        ...List.generate(
                          5,
                          (index) {
                            return Column(
                              children: [
                                Container(
                                  height: 40,
                                  decoration: BoxDecoration(
                                      color: itemColor,
                                      borderRadius: radius(5)),
                                ),
                                sizeH10(),
                                ...List.generate(
                                  3,
                                  (index) {
                                    return ListTile(
                                      contentPadding:
                                          const EdgeInsets.only(left: 10),
                                      leading: CircleAvatar(
                                        radius: 12,
                                        backgroundColor: itemColor,
                                      ),
                                      title: Container(
                                          height: 25,
                                          width: getScreenWidth(context) * .7,
                                          decoration: BoxDecoration(
                                              color: itemColor,
                                              borderRadius: radius(5))),
                                      subtitle: Container(
                                          height: 25,
                                          margin:
                                              const EdgeInsets.only(top: 10),
                                          width: getScreenWidth(context) * .7,
                                          decoration: BoxDecoration(
                                              color: itemColor,
                                              borderRadius: radius(5))),
                                    );
                                  },
                                ),
                                sizeH10(),
                              ],
                            );
                          },
                        )
                      ],
                    ),
                  ],
                ),
              )),
        ),
      ],
    );
  }
}
