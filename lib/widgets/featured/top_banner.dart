import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';
import 'package:udemy_x_ho_growth/controllers/cubit/top_banner_cubit.dart';

class TopBanner extends StatelessWidget with text_with_button, utils {
  const TopBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: getScreenWidth(context),
        alignment: Alignment.center,
        child: Column(
          children: [
            BlocBuilder<TopBannerCubit, bool>(
              builder: (context, state) {
                return state
                    ? Container(
                        color: CustomColors.primaryColor,
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                iconButton(
                                    onTap: () {
                                      // nothing to work
                                    },
                                    icon: Icon(Icons.add,
                                        color: CustomColors.primaryColor)),
                                Expanded(
                                    child: text(
                                        text: CustomStrings.bannerTitle,
                                        fontSize: 12,
                                        textAlign: TextAlign.center)),
                                Container(
                                  margin: const EdgeInsets.all(5),
                                  height: 20,
                                  width: 25,
                                  child: iconButton(
                                      onTap: () {
                                        printDebug(">>> called");
                                        context
                                            .read<TopBannerCubit>()
                                            .changeBannerState(false);
                                      },
                                      icon: Image.asset(
                                        CustomImages.icon_cancel_light,
                                        height: 20,
                                      )),
                                ),
                              ],
                            ),
                            text(
                              text: CustomStrings.bannerTimer,
                              fontSize: 14,
                              fontWeight: 5,
                            ),
                          ],
                        ),
                      )
                    : Container();
              },
            ),
            // sizeH10(),
            SizedBox(
                height: 200,
                width: getScreenWidth(context),
                child: Image.asset(
                  CustomImages.banner,
                  fit: BoxFit.cover,
                ))
          ],
        ));
  }
}
