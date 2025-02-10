import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class FeaturedScreen extends StatelessWidget with text_with_button, utils {
  FeaturedScreen({super.key});

  List<String> tabList = [
    "Development",
    "IT & Software",
    "Business",
    "Desgin",
    "Lifestlye",
    "Marketing",
    "Music"
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    context.read<ButtonTabCubit>().resetButtonTab();
    return Scaffold(
      backgroundColor: theme.canvasColor,
      body: RemoveScrollViewColor(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomAppBar(
                showSignInButton: true,
                showNotification: true,
                onNotificationTap: () {
                  Navigation.pushNamed(notificationScreen);
                },
              ),
              TopBanner(),
              CP(
                h: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizeH10(),
                    FeaturedTop(),
                    sizeH25(),
                    // * button tab
                    text(
                        text: CustomStrings.categories,
                        fontSize: 25,
                        textColor: theme.cardColor,
                        fontWeight: 7),
                    sizeH10(),
                    BlocBuilder<ButtonTabCubit, int>(
                      builder: (context, state) {
                        return ButtonTab(
                          listValue: tabList,
                          backgroundColor: theme.canvasColor,
                          textColorActive: theme.splashColor,
                          textColorInActive: theme.cardColor,
                          onIndexChanged: (value) {
                            context
                                .read<ButtonTabCubit>()
                                .changeButtonTab(value);
                          },
                          inActiveBorderColor: CustomColors.primaryColor,
                          currentIndex: state,
                          fontWeight: 5,
                          textSize: 14,
                          inActiveBackgroundColor: CustomColors.primaryColor,
                        );
                      },
                    ),
                    sizeH25(),
                    text(
                      text:
                          'Because you viewed "Introduction to Game Local" gffg',
                      fontSize: 25,
                      overflow: TextOverflow.ellipsis,
                      fontWeight: 7,
                      textColor: theme.cardColor,
                    ),
                    sizeH10(),
                    SizedBox(
                      height: 320,
                      width: getScreenWidth(context),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: 10 + 1,
                        itemBuilder: (context, index) {
                          final heroTag = 'intro$index';
                          return index < 10
                              ? ProductView(
                                  bestSeller: true,
                                  label: "How to Draw Cute Cartoon Characters",
                                  sub_label: "Ben Colefax",
                                  rating: 4.5,
                                  price: 3299,
                                  image_url: CustomImages.item1,
                                  peopleCount: 5148,
                                  heroTag: heroTag,
                                  onTap: () {
                                    Navigation.pushNamedArgs(
                                        detailedScreen, {"heroTag": heroTag});
                                  },
                                )
                              : SeeAllButton(
                                  onTap: () {
                                    Navigation.pushNamed(seeAllCoursesScreen);
                                  },
                                );
                        },
                      ),
                    ),
                    sizeH10(),
                    text(
                      text: 'Top courses in Development',
                      fontSize: 25,
                      overflow: TextOverflow.ellipsis,
                      fontWeight: 5,
                      textColor: theme.cardColor,
                    ),
                    sizeH10(),
                    SizedBox(
                      height: 320,
                      width: getScreenWidth(context),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: 10 + 1,
                        itemBuilder: (context, index) {
                          final heroTag = 'intro1$index';
                          return index < 10
                              ? ProductView(
                                  heroTag: heroTag,
                                  label: "How to Draw Cute Cartoon Characters",
                                  sub_label: "Ben Colefax",
                                  rating: 4.5,
                                  price: 3299,
                                  image_url: CustomImages.item1,
                                  peopleCount: 5148,
                                  onTap: () {
                                    Navigation.pushNamedArgs(
                                        detailedScreen, {"heroTag": heroTag});
                                  },
                                )
                              : SeeAllButton(
                                  onTap: () {
                                    Navigation.pushNamed(seeAllCoursesScreen);
                                  },
                                );
                        },
                      ),
                    ),
                    sizeH10(),
                    text(
                      text: 'Top courses in Development',
                      fontSize: 25,
                      overflow: TextOverflow.ellipsis,
                      fontWeight: 5,
                      textColor: theme.cardColor,
                    ),
                    sizeH10(),
                    SizedBox(
                      height: 320,
                      width: getScreenWidth(context),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: 10 + 1,
                        itemBuilder: (context, index) {
                          final heroTag = 'intro2$index';
                          return index < 10
                              ? ProductView(
                                  heroTag: heroTag,
                                  label: "How to Draw Cute Cartoon Characters",
                                  sub_label: "Ben Colefax",
                                  rating: 4.5,
                                  price: 3299,
                                  image_url: CustomImages.item1,
                                  peopleCount: 5148,
                                  onTap: () {
                                    Navigation.pushNamedArgs(
                                        detailedScreen,
                                        Navigation.pushNamedArgs(detailedScreen,
                                            {"heroTag": heroTag}));
                                  },
                                )
                              : SeeAllButton(
                                  onTap: () {
                                    Navigation.pushNamed(seeAllCoursesScreen);
                                  },
                                );
                        },
                      ),
                    ),
                    sizeH25(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
