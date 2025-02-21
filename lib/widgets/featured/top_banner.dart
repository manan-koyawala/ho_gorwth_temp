import 'package:dots_indicator/dots_indicator.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class TopBanner extends StatefulWidget {
  const TopBanner({super.key});

  @override
  State<TopBanner> createState() => _TopBannerState();
}

class _TopBannerState extends State<TopBanner> with text_with_button, utils {
  List<String> sliders = [
    CustomImages.slider1,
    CustomImages.slider2,
    CustomImages.slider3,
    CustomImages.slider4,
    CustomImages.slider5,
  ];

  int indicator = 0;

  changeIndicator(int i) {
    setState(() {
      indicator = i;
    });
  }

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
                                    onTap: () {},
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
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                CarouselSlider(
                  disableGesture: true,
                  options: CarouselOptions(
                    autoPlayCurve: Curves.decelerate,
                    autoPlay: true,
                    autoPlayInterval: Duration(seconds: 3),
                    autoPlayAnimationDuration: Duration(milliseconds: 800),
                    enlargeCenterPage: true,
                    aspectRatio: 16 / 9,
                    viewportFraction: 1.0,
                    onPageChanged: (index, reason) {
                      changeIndicator(index);
                    },
                  ),
                  items: sliders.map((image) {
                    return Builder(
                      builder: (BuildContext context) {
                        return SizedBox(
                          height: 200,
                          width: getScreenWidth(context),
                          child: Image.asset(
                            image,
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
                CP(
                  v: 8,
                  child: DotsIndicator(
                      dotsCount: sliders.length,
                      position: indicator,
                      decorator: DotsDecorator(
                        color: CustomColors.indicator, // Inactive color
                        activeColor: white,
                      )),
                )
              ],
            ),
          ],
        ));
  }
}
