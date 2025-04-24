import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/widgets/app_logo.dart';
import 'package:udemy_x_ho_growth/widgets/categories.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/widgets/categories_shimmer_effect.dart';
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
  List<String> categoryList = [];

  @override
  void initState() {
    context.read<DashboardCourseBloc>().add(DashboardCourseLoadEvent());
    super.initState();
  }

  DashboardCoursesModel? model;

  List<Records> allCoursesList = [];
  List<Records> offlineCoursesList = [];
  List<Records> onlineCoursesList = [];
  List<Records> recordedCoursesList = [];
  List<Records> liveCoursesList = [];
  List<Records> webinarList = [];

  getLists() {
    printDebug(
        ">>> sdd ${model?.getPublicCourses?.records?.elementAt(1).courseType.slug}");

    if (model == null ||
        model!.getPublicCourses == null ||
        model!.getPublicCourses!.records == null) {
      printDebug(">>> Model or records data is null");
      return;
    } else {
      setState(() {
        allCoursesList = model!.getPublicCourses!.records!;
      });
      for (var course in model!.getPublicCourses!.records!) {
        // * filter recorded courses
        if (course.courseType.slug.trim().toLowerCase() ==
            CustomStrings.recorded_course_slug) {
          setState(() {
            recordedCoursesList.add(course);
          });
        }

        // * fliter live online courses
        if (course.courseType.slug.trim().toLowerCase() ==
                CustomStrings.live_course_slug &&
            course.courseMode?.name.toLowerCase() ==
                CustomStrings.live_course_online_mode) {
          setState(() {
            onlineCoursesList.add(course);
          });
        }

        // * fliter live offline courses
        if (course.courseType.slug.trim().toLowerCase() ==
                CustomStrings.live_course_slug &&
            course.courseMode?.name.toLowerCase() ==
                CustomStrings.live_course_offline_mode) {
          setState(() {
            offlineCoursesList.add(course);
          });
        }

        // * fliter live courses
        if (course.courseType.slug.trim().toLowerCase() ==
            CustomStrings.live_course_slug) {
          setState(() {
            liveCoursesList.add(course);
          });
        }

        // * fliter webinar courses
        if (course.courseType.slug.trim().toLowerCase() ==
            CustomStrings.webinar_course_slug) {
          setState(() {
            webinarList.add(course);
          });
        }

        // * filter category list
        Set<String> uniqueCategory = {};
        model!.getPublicCourses!.records!.where((e) {
          return uniqueCategory.add(e.courseType.name);
        }).toList();
        setState(() {
          categoryList = uniqueCategory.toList();
          categoryList.add(CustomStrings.all);
          categoryList.sort();
        });
      }
    }

    printDebug(">>> RECORDED COURSES LENGTH ${recordedCoursesList.length}");
    printDebug(">>> ONLINE COURSES LENGTH ${onlineCoursesList.length}");
    printDebug(">>> OFFLINE COURSES LENGTH ${offlineCoursesList.length}");
    printDebug(">>> LIVE COURSES LENGTH ${liveCoursesList.length}");
  }

  onCategoryClicked(value) {
    switch (value) {
      // * all courses
      case 0:
        Navigation.pushNamedArgs(seeAllCoursesScreen, {
          CustomStrings.course_list: allCoursesList,
          CustomStrings.course_label: CustomStrings.all_courses
        });
        break;
      // * live courses
      case 1:
        Navigation.pushNamedArgs(seeAllCoursesScreen, {
          CustomStrings.course_list: liveCoursesList,
          CustomStrings.course_label: CustomStrings.live_courses
        });
        break;
      // * recorded courses
      case 2:
        Navigation.pushNamedArgs(seeAllCoursesScreen, {
          CustomStrings.course_list: recordedCoursesList,
          CustomStrings.course_label: CustomStrings.recorded_courses
        });
        break;
      // * webinars
      case 3:
        Navigation.pushNamedArgs(seeAllCoursesScreen, {
          CustomStrings.course_list: webinarList,
          CustomStrings.course_label: CustomStrings.webinars
        });
        break;
      default:
        Navigation.pushNamedArgs(seeAllCoursesScreen, {
          CustomStrings.course_list: allCoursesList,
          CustomStrings.course_label: CustomStrings.all_courses
        });
    }
  }

  onProductViewClick(String course_id, String heroTag) {
    Navigation.pushNamedArgs(
        detailedScreen, {"heroTag": heroTag, "courseId": course_id});
  }

  DateTime? _lastBackPressed;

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
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) {
              return;
            }

            if (_lastBackPressed == null ||
                DateTime.now().difference(_lastBackPressed!) >
                    const Duration(seconds: 5)) {
              toast(CustomStrings.msg_press_back);
              _lastBackPressed = DateTime.now();
            } else {
              if (Platform.isAndroid) {
                SystemNavigator.pop();
              } else if (Platform.isIOS) {
                exit(0);
              }
            }
          },
          child: Scaffold(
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
                                        Navigation.pushNamed(
                                            notificationScreen);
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
                                      backgroundColor:
                                          CustomColors.primaryColor,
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
                          categoryList.isEmpty
                              ? CategoriesShimmer()
                              : Categories(
                                  listValue: categoryList,
                                  onIndexChanged: onCategoryClicked),
                          sizeH25(),
                          text(
                            text: CustomStrings.upcoming_offline_courses,
                            fontSize: 25,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: 7,
                            textColor: theme.cardColor,
                          ),
                          sizeH10(),
                          SizedBox(
                            height: 320,
                            width: getScreenWidth(context),
                            child: offlineCoursesList.isEmpty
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
                                    child: onlineCoursesList.isEmpty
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
                                            itemCount:
                                                offlineCoursesList.length <= 5
                                                    ? offlineCoursesList.length
                                                    : 6,
                                            itemBuilder: (context, index) {
                                              final heroTag = 'intro$index';
                                              final course =
                                                  offlineCoursesList[index];

                                              if (index < 5) {
                                                return ProductView(
                                                  bestSeller: true,
                                                  label: course.name,
                                                  sub_label:
                                                      course.amount.toString(),
                                                  rating: 4.5,
                                                  price: course.sellPrice
                                                      .toDouble(),
                                                  image_url:
                                                      course.images[0].original,
                                                  peopleCount: 5148,
                                                  heroTag: heroTag,
                                                  costType: course.costType,
                                                  courseLevel:
                                                      course.courseLevel?.name,
                                                  onTap: () {
                                                    onProductViewClick(
                                                        course.id, heroTag);
                                                  },
                                                );
                                              }
                                              if (offlineCoursesList.length >
                                                      5 &&
                                                  index == 5) {
                                                return SeeAllButton(
                                                  onTap: () {
                                                    Navigation.pushNamedArgs(
                                                        seeAllCoursesScreen, {
                                                      CustomStrings.course_list:
                                                          offlineCoursesList,
                                                      CustomStrings
                                                              .course_label:
                                                          CustomStrings
                                                              .upcoming_offline_courses
                                                    });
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
                            text: CustomStrings.upcoming_online_courses,
                            fontSize: 25,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: 7,
                            textColor: theme.cardColor,
                          ),
                          sizeH10(),
                          SizedBox(
                            height: 320,
                            width: getScreenWidth(context),
                            child: onlineCoursesList.isEmpty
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
                                    itemCount: onlineCoursesList.length <= 5
                                        ? onlineCoursesList.length
                                        : 6,
                                    itemBuilder: (context, index) {
                                      final heroTag = 'intro1$index';
                                      final course = onlineCoursesList[index];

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
                                          courseLevel: course.courseLevel?.name,
                                          onTap: () {
                                            onProductViewClick(
                                                course.id, heroTag);
                                          },
                                        );
                                      }
                                      if (onlineCoursesList.length > 5 &&
                                          index == 5) {
                                        return SeeAllButton(
                                          onTap: () {
                                            Navigation.pushNamedArgs(
                                                seeAllCoursesScreen, {
                                              CustomStrings.course_list:
                                                  onlineCoursesList,
                                              CustomStrings.course_label:
                                                  CustomStrings
                                                      .upcoming_online_courses
                                            });
                                          },
                                        );
                                      }

                                      return SizedBox();
                                    },
                                  ),
                          ),
                          sizeH10(),
                          text(
                            text: CustomStrings.recorded_courses,
                            fontSize: 25,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: 7,
                            textColor: theme.cardColor,
                          ),
                          sizeH10(),
                          SizedBox(
                            height: 320,
                            width: getScreenWidth(context),
                            child: recordedCoursesList.isEmpty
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
                                    itemCount: recordedCoursesList.length <= 5
                                        ? recordedCoursesList.length
                                        : 6,
                                    itemBuilder: (context, index) {
                                      final heroTag = 'intro2$index';
                                      final course = recordedCoursesList[index];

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
                                          courseLevel: course.courseLevel?.name,
                                          onTap: () {
                                            onProductViewClick(
                                                course.id, heroTag);
                                          },
                                        );
                                      }
                                      if (recordedCoursesList.length > 5 &&
                                          index == 5) {
                                        return SeeAllButton(
                                          onTap: () {
                                            Navigation.pushNamedArgs(
                                                seeAllCoursesScreen, {
                                              CustomStrings.course_list:
                                                  recordedCoursesList,
                                              CustomStrings.course_label:
                                                  CustomStrings.recorded_courses
                                            });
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
          ),
        );
      },
    );
  }
}
