import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/screens/Payment_Screen.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class DetailedProductScreen extends StatelessWidget
    with text_with_button, utils {
  DetailedProductScreen({super.key, required this.heroTag});
  final String heroTag;

  bool isTrue = true;
  List<String> learnings = [
    "Learn CSS3 media queries.",
    "Integrate Google's HTML5 Shiv JavaScript.",
    "Make CSS rules specifically for Internet Explorer.",
    "Learn image slicing and optimization techniques in Photoshop.",
    "Develop strategies for HTML markup.",
    "Consider design adaptation for multiple screens.",
    "and much more.."
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: BlocBuilder<ScrollCubit, ScrollVisibilityState>(
          builder: (context, state) {
            return state.isFabVisible
                ? Container(
                    height: 70,
                    width: getScreenWidth(context),
                    decoration: BoxDecoration(
                        color: theme.canvasColor,
                        border: Border(
                            top: BorderSide(
                          color: theme.hoverColor,
                        ))),
                    child: CP(
                      h: 16,
                      child: Row(
                        children: [
                          CP(
                            child: text(
                              text: "${rupeeSymbol}499.00",
                              fontSize: 26,
                              fontWeight: 7,
                              textColor: theme.cardColor,
                            ),
                          ),
                          sizeW(15),
                          Expanded(child: ThemeButton(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => PaymentScreen()));
                            },
                          ))
                        ],
                      ),
                    ),
                  )
                : Container();
          },
        ),
        body: RemoveScrollViewColor(
          child: NotificationListener<ScrollNotification>(
            onNotification: (scrollNotification) {
              if (scrollNotification is ScrollUpdateNotification) {
                // Update the visibility of the FAB based on the scroll position
                context.read<ScrollCubit>().updateVisibility(
                      scrollNotification.metrics.pixels,
                      getScreenHeight(context),
                    );
              }
              return false;
            },
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CustomAppBar(
                    showBack: true,
                    showShareIcon: true,
                  ),
                  sizeH25(),
                  CP(
                    h: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: 200,
                              width: getScreenWidth(context),
                              decoration: BoxDecoration(
                                borderRadius: radius(5),
                              ),
                              child: Stack(
                                children: [
                                  SizedBox(
                                    height: 200,
                                    width: getScreenWidth(context),
                                    child: Hero(
                                      tag: heroTag,
                                      child: ClipRRect(
                                        borderRadius: radius(5),
                                        child: Image.asset(
                                          CustomImages.item1,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    height: 200,
                                    width: getScreenWidth(context),
                                    decoration: BoxDecoration(
                                      color: const Color.fromARGB(71, 0, 0, 0),
                                      borderRadius: radius(5),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.center,
                                    child: Icon(
                                      CupertinoIcons.play_fill,
                                      color: white,
                                      size: 100,
                                    ),
                                  ),
                                  CP(
                                    v: 16,
                                    child: Align(
                                      alignment: Alignment.bottomCenter,
                                      child: text(
                                        text: CustomStrings.preview_this_course,
                                        fontSize: 16,
                                        textColor: white,
                                        fontWeight: 7,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizeH(15),
                        text(
                          text: "Creating Responsive Web Design",
                          fontSize: 28,
                          softWrap: true,
                          textColor: theme.cardColor,
                        ),
                        sizeH10(),
                        text(
                            text:
                                "Learn how to optimize your webpages for different screen sizes and platforms.",
                            fontSize: 18,
                            textColor: theme.focusColor),
                        sizeH10(),
                        MyRatingBar(
                          rating: 4.5,
                          onRatingUpdate: (rating) {},
                          showRatingBack: true,
                        ),
                        sizeH10(),
                        text(
                          text:
                              "(703 ${CustomStrings.ratings}) 4,971 ${CustomStrings.students}",
                          fontSize: 12,
                          softWrap: true,
                          textColor: theme.focusColor,
                        ),
                        sizeH(15),
                        Row(
                          children: [
                            text(
                              text: "${CustomStrings.created_by} ",
                              fontSize: 12,
                              textColor: theme.focusColor,
                            ),
                            text(
                              text: "Chris Converse",
                              fontSize: 12,
                              textColor: theme.hoverColor,
                              fontWeight: 7,
                            )
                          ],
                        ),
                        sizeH10(),
                        Row(
                          children: [
                            Icon(
                              Icons.info,
                              color: theme.focusColor,
                              size: 18,
                            ),
                            sizeW(5),
                            text(
                                text: "${CustomStrings.last_updated} 10/2014",
                                fontSize: 12,
                                textColor: theme.focusColor)
                          ],
                        ),
                        sizeH10(),
                        SeeMoreText(
                            icon: Icons.language, label: "English, Hindi"),
                        sizeH10(),
                        SeeMoreText(
                            icon: Icons.subtitles_sharp,
                            label: "English, Hindi, Gujarati"),
                        sizeH25(),
                        text(
                          text: "${rupeeSymbol}499.00",
                          fontSize: 20,
                          fontWeight: 7,
                          textColor: theme.cardColor,
                        ),
                        sizeH(10),
                        ThemeButton(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PaymentScreen()),
                            );
                          },
                        ),
                        sizeH25(),
                        AddToCart(
                          onTap: () {},
                        ),
                        sizeH25(),
                        Learnings(
                          learnings: learnings,
                        ),
                        sizeH10(),
                        Curriculum(),
                        sizeH(15),
                        CourseIncludes(),
                        sizeH25(),
                        Requirements(),
                        sizeH25(),
                        Description(),
                        sizeH25(),
                        StudentFeedback(),
                        sizeH(100),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
