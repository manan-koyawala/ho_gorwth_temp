import 'package:shimmer/shimmer.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class DetailedScreenShimmerView extends StatelessWidget with utils {
  const DetailedScreenShimmerView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color itemColor = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.imageBlendColor;
    Color effect = theme.brightness == Brightness.light
        ? Colors.grey.shade200
        : CustomColors.appWhite;
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        CustomAppBar(
          showBack: true,
        ),
        CP(
          h: 16,
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: effect,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // sizeH(5),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     CircleAvatar(
                //       radius: 15,
                //       backgroundColor: itemColor,
                //     ),
                //     CircleAvatar(
                //       radius: 15,
                //       backgroundColor: itemColor,
                //     ),
                //   ],
                // ),
                sizeH25(),
                Container(
                  height: 230,
                  width: getScreenWidth(context),
                  decoration:
                      BoxDecoration(color: itemColor, borderRadius: radius(10)),
                ),
                sizeH(15),
                Container(
                  height: 30,
                  color: itemColor,
                ),
                sizeH(15),
                Container(
                  height: 20,
                  color: itemColor,
                ),
                sizeH10(),
                Row(
                  children: [
                    Container(
                      height: 20,
                      width: 50,
                      color: itemColor,
                    ),
                    sizeW10(),
                    Container(
                      height: 20,
                      width: 20,
                      color: itemColor,
                    ),
                  ],
                ),
                sizeH(15),
                Row(
                  children: [
                    Container(
                      height: 20,
                      width: 50,
                      color: itemColor,
                    ),
                    sizeW10(),
                    Container(
                      height: 20,
                      width: 50,
                      color: itemColor,
                    ),
                  ],
                ),
                sizeH(15),
                Container(
                  height: 20,
                  width: getScreenWidth(context) * .4,
                  color: itemColor,
                ),
                sizeH(15),
                Container(
                  height: 20,
                  width: getScreenWidth(context) * .4,
                  color: itemColor,
                ),
                sizeH(20),
                Container(
                  height: 30,
                  width: 100,
                  color: itemColor,
                ),
                sizeH(15),
                Container(
                  height: 50,
                  color: itemColor,
                ),
                sizeH25(),
                Container(
                  height: 50,
                  color: itemColor,
                ),
                sizeH25(),
                Container(
                  height: 25,
                  width: getScreenWidth(context) / 5,
                  color: itemColor,
                ),
                sizeH(15),
                Container(
                  height: 40,
                  color: itemColor,
                ),
                sizeH25(),
                Container(
                  height: 25,
                  width: getScreenWidth(context) / 5,
                  color: itemColor,
                ),
                sizeH(15),
                Container(
                  height: 40,
                  color: itemColor,
                ),
                sizeH25(),
                Container(
                  height: 25,
                  width: getScreenWidth(context) / 5,
                  color: itemColor,
                ),
                sizeH(15),
                Container(
                  height: 40,
                  color: itemColor,
                ),
                sizeH25(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
