import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/widgets/app_logo.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/dashboard_courses/dashboard_course_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/dashboard_courses/dashboard_course_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/dashboard_courses/dashboard_course_event.dart';

class FeaturedScreen extends StatefulWidget {
  const FeaturedScreen({super.key});

  @override
  State<FeaturedScreen> createState() => _FeaturedScreenState();
}

class _FeaturedScreenState extends State<FeaturedScreen>
    with text_with_button, utils {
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
  void initState() {
    context.read<DashboardCourseBloc>().add(DashboardCourseLoadEvent());
    super.initState();
  }

  DashboardCoursesModel? model;

  List<Records> offlineList = [];
  List<Records> onlineList = [];
  List<Records> recordedList = [];

  getLists() {
    printDebug(
        ">>> sdd ${model?.getPublicCourses?.records?.elementAt(1).courseType.slug}");

    if (model == null ||
        model!.getPublicCourses == null ||
        model!.getPublicCourses!.records == null) {
      printDebug(">>> Model or records data is null");
      return;
    } else {
      for (var course in model!.getPublicCourses!.records!) {
        // * filter recorded courses
        if (course.courseType.slug.trim().toLowerCase() ==
            CustomStrings.recorded_course_slug) {
          setState(() {
            recordedList.add(course);
          });
        }

        // * fliter live online courses
        if (course.courseType.slug.trim().toLowerCase() ==
                CustomStrings.live_course_slug &&
            course.courseMode?.name.toLowerCase() ==
                CustomStrings.live_course_online_mode) {
          setState(() {
            onlineList.add(course);
          });
        }

        // * fliter live offline courses
        if (course.courseType.slug.trim().toLowerCase() ==
                CustomStrings.live_course_slug &&
            course.courseMode?.name.toLowerCase() ==
                CustomStrings.live_course_offline_mode) {
          setState(() {
            offlineList.add(course);
          });
        }
      }
    }

    printDebug(">>> RECORDED LENGTH ${recordedList.length}");
    printDebug(">>> ONLINE LENGTH ${onlineList.length}");
    printDebug(">>> OFFLINE LENGTH ${offlineList.length}");
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    context.read<ButtonTabCubit>().resetButtonTab();
    return BlocConsumer<DashboardCourseBloc, DashboardCourseState>(
      listener: (context, state) {
        if (state is DashboardCourseNoInternetState) {
          toast(CustomStrings.no_internet);
        } else if (state is DashboardCoursesErrorState) {
          toast(CustomStrings.something_went_wrong);
        } else if (state is DashboardCoursesLoadedState) {
          setState(() {
            model = state.dashboardCoursesModel;
          });
          getLists();
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: theme.canvasColor,
          body: RemoveScrollViewColor(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 70,
                    width: getScreenWidth(context),
                    decoration: BoxDecoration(
                      color: theme.canvasColor,
                    ),
                    child: CP(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CP(
                            h: 6,
                            child: SizedBox(
                                height: 60,
                                child: theme.brightness == Brightness.light
                                    ? AppLogoDark()
                                    : AppLogoLight()),
                          ),
                          CP(
                            h: 16,
                            child: Stack(
                              children: [
                                inkWell(
                                    onTap: () {
                                      Navigation.pushNamed(notificationScreen);
                                    },
                                    child: Icon(
                                      CupertinoIcons.bell,
                                      color: theme.cardColor,
                                      size: 28,
                                    )),
                                Positioned(
                                  right: 5,
                                  top: 0,
                                  child: CircleAvatar(
                                    radius: 5,
                                    backgroundColor: CustomColors.primaryColor,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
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
                              inActiveBackgroundColor:
                                  CustomColors.primaryColor,
                            );
                          },
                        ),
                        sizeH25(),
                        text(
                          text: CustomStrings.upcoming_offline_batches,
                          fontSize: 25,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: 7,
                          textColor: theme.cardColor,
                        ),
                        sizeH10(),
                        SizedBox(
                          height: 320,
                          width: getScreenWidth(context),
                          child: offlineList.isEmpty
                              ? ListView.builder(
                                  physics: NeverScrollableScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: 5,
                                  itemBuilder: (context, index) {
                                    return ProductShimmerView();
                                  },
                                )
                              : SizedBox(
                                  height: 320,
                                  width: getScreenWidth(context),
                                  child: onlineList.isEmpty
                                      ? ListView.builder(
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          scrollDirection: Axis.horizontal,
                                          itemCount: 5,
                                          itemBuilder: (context, index) {
                                            return ProductShimmerView();
                                          },
                                        )
                                      : ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          shrinkWrap: true,
                                          itemCount: offlineList.length <= 5
                                              ? offlineList.length
                                              : 6,
                                          itemBuilder: (context, index) {
                                            final heroTag = 'intro$index';
                                            final course = offlineList[index];

                                            if (index < 5) {
                                              return ProductView(
                                                bestSeller: true,
                                                label: course.name,
                                                sub_label:
                                                    course.amount.toString(),
                                                rating: 4.5,
                                                price:
                                                    course.sellPrice.toDouble(),
                                                image_url:
                                                    course.images[0].original,
                                                peopleCount: 5148,
                                                heroTag: heroTag,
                                                costType: course.costType,
                                                onTap: () {
                                                  Navigation.pushNamedArgs(
                                                      detailedScreen,
                                                      {"heroTag": heroTag});
                                                },
                                              );
                                            }
                                            if (offlineList.length > 5 &&
                                                index == 5) {
                                              return SeeAllButton(
                                                onTap: () {
                                                  Navigation.pushNamed(
                                                      seeAllCoursesScreen);
                                                },
                                              );
                                            }

                                            return SizedBox();
                                          },
                                        ),
                                ),
                        ),
                        sizeH10(),
                        text(
                          text: CustomStrings.upcoming_online_batches,
                          fontSize: 25,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: 5,
                          textColor: theme.cardColor,
                        ),
                        sizeH10(),
                        SizedBox(
                          height: 320,
                          width: getScreenWidth(context),
                          child: onlineList.isEmpty
                              ? ListView.builder(
                                  physics: NeverScrollableScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: 5,
                                  itemBuilder: (context, index) {
                                    return ProductShimmerView();
                                  },
                                )
                              : ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemCount: onlineList.length <= 5
                                      ? onlineList.length
                                      : 6,
                                  itemBuilder: (context, index) {
                                    final heroTag = 'intro1$index';
                                    final course = onlineList[index];

                                    if (index < 5) {
                                      return ProductView(
                                        bestSeller: true,
                                        label: course.name,
                                        sub_label: course.amount.toString(),
                                        rating: 4.5,
                                        price: course.sellPrice.toDouble(),
                                        image_url: course.images[0].original,
                                        peopleCount: 5148,
                                        heroTag: heroTag,
                                        costType: course.costType,
                                        onTap: () {
                                          Navigation.pushNamedArgs(
                                              detailedScreen,
                                              {"heroTag": heroTag});
                                        },
                                      );
                                    }
                                    if (onlineList.length > 5 && index == 5) {
                                      return SeeAllButton(
                                        onTap: () {
                                          Navigation.pushNamed(
                                              seeAllCoursesScreen);
                                        },
                                      );
                                    }

                                    return SizedBox();
                                  },
                                ),
                        ),
                        sizeH10(),
                        text(
                          text: CustomStrings.recorded_batches,
                          fontSize: 25,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: 5,
                          textColor: theme.cardColor,
                        ),
                        sizeH10(),
                        SizedBox(
                          height: 320,
                          width: getScreenWidth(context),
                          child: recordedList.isEmpty
                              ? ListView.builder(
                                  physics: NeverScrollableScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: 5,
                                  itemBuilder: (context, index) {
                                    return ProductShimmerView();
                                  },
                                )
                              : ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemCount: recordedList.length <= 5
                                      ? recordedList.length
                                      : 6,
                                  itemBuilder: (context, index) {
                                    final heroTag = 'intro2$index';
                                    final course = recordedList[index];

                                    if (index < 5) {
                                      return ProductView(
                                        bestSeller: true,
                                        label: course.name,
                                        sub_label: course.amount.toString(),
                                        rating: 4.5,
                                        price: course.sellPrice.toDouble(),
                                        image_url: course.images[0].original,
                                        peopleCount: 5148,
                                        heroTag: heroTag,
                                        costType: course.costType,
                                        onTap: () {
                                          Navigation.pushNamedArgs(
                                              detailedScreen,
                                              {"heroTag": heroTag});
                                        },
                                      );
                                    }
                                    if (recordedList.length > 5 && index == 5) {
                                      return SeeAllButton(
                                        onTap: () {
                                          Navigation.pushNamed(
                                              seeAllCoursesScreen);
                                        },
                                      );
                                    }

                                    return SizedBox();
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
      },
    );
  }
}
