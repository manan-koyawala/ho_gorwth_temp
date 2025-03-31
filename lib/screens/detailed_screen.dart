import 'package:video_player/video_player.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:udemy_x_ho_growth/screens/Payment_Screen.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/course_details_model.dart';
import 'package:udemy_x_ho_growth/widgets/detailed_screen/instructor.dart';
import 'package:udemy_x_ho_growth/widgets/detailed_screen/show_sections.dart';
import 'package:udemy_x_ho_growth/widgets/detailed_screen/skills_covered.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/course_detail/course_details_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/course_detail/course_details_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/course_detail/course_details_state.dart';
import 'package:udemy_x_ho_growth/widgets/detailed_screen/detailed_screen_shimmer_view.dart';

class DetailedProductScreen extends StatefulWidget
    with text_with_button, utils {
  final String heroTag;
  final String courseId;

  DetailedProductScreen(
      {super.key, required this.heroTag, required this.courseId});

  @override
  State<DetailedProductScreen> createState() => _DetailedProductScreenState();
}

class _DetailedProductScreenState extends State<DetailedProductScreen>
    with utils, text_with_button {
  bool shareCourse = false;

  List<Highlights> learnings = [];

  CourseDetailsModel? courseDetailsModel;

  String getLanguages = "";

  String authors = "";

  double courseRating = 0;

  List<Mentor> instructors = [];

  late FlickManager flickManager;

  @override
  void dispose() {
    super.dispose();
    flickManager.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PopScope(
        canPop: true,
        onPopInvokedWithResult: (didPop, result) async {
          if (didPop) {
            context.read<ScrollCubit>().resetVisibility();
            flickManager.dispose();
          }
        },
        child: SafeArea(
          child: Scaffold(
            backgroundColor: theme.canvasColor,
            body: BlocProvider(
              create: (_) => CourseDetailsBloc()
                ..add(CourseDetailsLoadEvent(course_id: widget.courseId)),
              child: BlocConsumer<CourseDetailsBloc, CourseDetailsState>(
                listener: (context, state) {},
                builder: (context, state) {
                  if (state is CourseDetailsNoInternetState) {
                    toast(CustomStrings.no_internet);
                    return DetailedScreenShimmerView();
                  } else if (state is CourseDetailsLoadingState) {
                    return DetailedScreenShimmerView();
                  } else if (state is CourseDetailsErrorState) {
                    toast(CustomStrings.something_went_wrong);
                    printDebug(
                        ">>> COURSE DETAILS ERROR OCCURED ${state.errorMessage}");
                    return DetailedScreenShimmerView();
                  } else if (state is CourseDetailsLoadedState) {
                    final course = state.courseDetailsModel.getPublicCourseById;
                    if (course != null) {
                      course.courseLanguages
                          .sort((a, b) => a.name.compareTo(b.name));
                      getLanguages = course.courseLanguages
                          .map((lang) => lang.name)
                          .join(", ");

                      authors =
                          course.mentor.map((m) => m.fullName).join(" | ");

                      instructors = course.mentor;
                      courseRating = course.averageStarCount;
                      learnings = course.highlights;
                      bool authorSeemore = course.mentor.length == 1;
                      int authorSize = course.mentor[0].fullName.length;
                      bool languageSeemore = course.courseLanguages.length == 1;
                      int languageSize = course.courseLanguages[0].name.length;

                      int quizCount = course.section
                          .expand((section) => section.lessons)
                          .where(
                              (lesson) => lesson.type.toLowerCase() == 'quiz')
                          .length;

                      int articleCount = course.section
                          .expand((section) => section.lessons)
                          .where(
                              (lesson) => lesson.type.toLowerCase() == 'docs')
                          .length;

                      printDebug(">>>ARTICLES $articleCount");
                      printDebug(">>> QUIZ $quizCount");

                      flickManager = FlickManager(
                        videoPlayerController: VideoPlayerController.networkUrl(
                            Uri.parse(course.previewVideo)),
                        autoPlay: false,
                      );

                      shareCourse = true;

                      String getPrice = course.costType == null ||
                              course.costType.isEmpty ||
                              course.costType.toLowerCase() ==
                                  CustomStrings.cost_type_free.toLowerCase()
                          ? CustomStrings.cost_type_free
                          : "$rupeeSymbol${course.sellPrice.toStringAsFixed(2)}";

                      return RemoveScrollViewColor(
                        child: NotificationListener<ScrollNotification>(
                            onNotification: (scrollNotification) {
                              if (scrollNotification
                                  is ScrollUpdateNotification) {
                                // Update the visibility of the FAB based on the scroll position
                                context.read<ScrollCubit>().updateVisibility(
                                      scrollNotification.metrics.pixels,
                                      getScreenHeight(context),
                                    );
                              }
                              return false;
                            },
                            child: Stack(
                              children: [
                                SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      CustomAppBar(
                                        showBack: true,
                                        showShareIcon: shareCourse,
                                      ),
                                      sizeH25(),
                                      CP(
                                        h: 16,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Stack(
                                              children: [
                                                Container(
                                                  height: 230,
                                                  width:
                                                      getScreenWidth(context),
                                                  decoration: BoxDecoration(
                                                    borderRadius: radius(5),
                                                  ),
                                                  child: Stack(
                                                    children: [
                                                      SizedBox(
                                                        height: 230,
                                                        width: getScreenWidth(
                                                            context),
                                                        child: Hero(
                                                          tag: widget.heroTag,
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                radius(5),
                                                            child: course
                                                                        .previewVideo ==
                                                                    ""
                                                                ? CachedImageViewer(
                                                                    image_url: course
                                                                        .images[
                                                                            0]
                                                                        .original)
                                                                : FlickVideoPlayer(
                                                                    flickManager:
                                                                        flickManager,
                                                                    flickVideoWithControls:
                                                                        FlickVideoWithControls(
                                                                      closedCaptionTextStyle:
                                                                          TextStyle(
                                                                              fontSize: 8),
                                                                      controls:
                                                                          FlickPortraitControls(
                                                                        fontSize:
                                                                            0,
                                                                        iconSize:
                                                                            0,
                                                                        progressBarSettings: FlickProgressBarSettings(
                                                                            height:
                                                                                0,
                                                                            playedColor:
                                                                                Colors.transparent,
                                                                            bufferedColor: Colors.transparent,
                                                                            backgroundColor: Colors.transparent,
                                                                            handleColor: Colors.transparent),
                                                                      ),
                                                                    ),
                                                                    flickVideoWithControlsFullscreen:
                                                                        FlickVideoWithControls(
                                                                      videoFit:
                                                                          BoxFit
                                                                              .contain,
                                                                      controls:
                                                                          FlickLandscapeControls(),
                                                                    ),
                                                                  ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            sizeH(15),
                                            text(
                                              text: course.name,
                                              fontSize: 28,
                                              softWrap: true,
                                              textColor: theme.cardColor,
                                            ),
                                            sizeH10(),
                                            text(
                                                text: course.shortDescription,
                                                maxLines: 2,
                                                fontSize: 18,
                                                textColor: theme.focusColor),
                                            sizeH10(),
                                            MyRatingBar(
                                              rating: courseRating,
                                              onRatingUpdate: (rating) {},
                                              showRatingBack: true,
                                            ),
                                            sizeH10(),
                                            text(
                                              text:
                                                  "(${course.totalUserRatings} ${CustomStrings.ratings}) ${course.courseEnrollmentCount} ${CustomStrings.students}",
                                              fontSize: 12,
                                              softWrap: true,
                                              textColor: theme.focusColor,
                                            ),
                                            sizeH(15),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                text(
                                                  text:
                                                      CustomStrings.created_by,
                                                  fontSize: 12,
                                                  textColor: theme.focusColor,
                                                ),
                                                Expanded(
                                                  child: SeeMoreText(
                                                      oneItem: authorSeemore,
                                                      trimLength: authorSize,
                                                      icon: Icons.language,
                                                      iconSize: 0,
                                                      label: authors),
                                                ),
                                              ],
                                            ),
                                            sizeH10(),
                                            SeeMoreText(
                                                oneItem: languageSeemore,
                                                trimLength: languageSize,
                                                icon: Icons.language,
                                                label: getLanguages),
                                            sizeH25(),
                                            text(
                                              text: getPrice,
                                              fontSize: 20,
                                              fontWeight: 7,
                                              textColor: theme.cardColor,
                                            ),
                                            sizeH(10),
                                            course.enrollmentStatus
                                                ? ThemeButton(
                                                    onTap: () {
                                                      CommonSharedPreferences
                                                          .setShowMyLearning(
                                                              true);
                                                      Navigation
                                                          .pushNamedAndRemoveUntil(
                                                              dashboardScreen);
                                                      printDebug(
                                                          ">>> ${CommonSharedPreferences.getShowMyLearning()}");
                                                    },
                                                    label: CustomStrings
                                                        .continue_learning,
                                                  )
                                                : Column(
                                                    children: [
                                                      ThemeButton(
                                                        label: course.costType
                                                                    .toLowerCase() ==
                                                                CustomStrings
                                                                    .cost_type_free
                                                                    .toLowerCase()
                                                            ? " Enroll now"
                                                            : null,
                                                        onTap: () {
                                                          Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        PaymentScreen(
                                                                          image_url: course
                                                                              .images[0]
                                                                              .original,
                                                                          amount:
                                                                              course.amount,
                                                                          courseAuthors:
                                                                              authors,
                                                                          courseName:
                                                                              course.name,
                                                                          sellPrice:
                                                                              course.sellPrice,
                                                                          courseType:
                                                                              course.costType,
                                                                          courseId:
                                                                              course.id,
                                                                        )),
                                                          );
                                                        },
                                                      ),
                                                      sizeH25(),
                                                      AddToCart(
                                                        onTap: () {},
                                                      ),
                                                    ],
                                                  ),
                                            sizeH25(),
                                            Learnings(
                                              learnings: learnings,
                                            ),
                                            sizeH(15),
                                            ShowSections(
                                                section: course.section),
                                            sizeH(15),
                                            CourseIncludes(
                                              articles: articleCount,
                                              hasCertificate:
                                                  course.hasCertificate,
                                              quizs: quizCount,
                                            ),
                                            sizeH25(),
                                            Requirements(
                                              requirements: course.requirements,
                                            ),
                                            sizeH25(),
                                            SkillsCovered(
                                                courseSkills:
                                                    course.courseSkills),
                                            sizeH25(),
                                            Description(
                                              description: course.description,
                                            ),
                                            sizeH25(),
                                            Instructor(
                                              instructors: instructors,
                                            ),
                                            sizeH25(),
                                            StudentFeedback(),
                                            sizeH(20),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  child: Container(
                                    color: theme.canvasColor,
                                    child: BlocBuilder<ScrollCubit,
                                        ScrollVisibilityState>(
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
                                                          text: getPrice,
                                                          fontSize: 26,
                                                          fontWeight: 7,
                                                          textColor:
                                                              theme.cardColor,
                                                        ),
                                                      ),
                                                      sizeW(15),
                                                      Expanded(
                                                          child: course
                                                                  .enrollmentStatus
                                                              ? ThemeButton(
                                                                  onTap: () {
                                                                    CommonSharedPreferences
                                                                        .setShowMyLearning(
                                                                            true);
                                                                    Navigation
                                                                        .pushNamedAndRemoveUntil(
                                                                            dashboardScreen);
                                                                    printDebug(
                                                                        ">>> ${CommonSharedPreferences.getShowMyLearning()}");
                                                                  },
                                                                  label: CustomStrings
                                                                      .continue_learning,
                                                                )
                                                              : ThemeButton(
                                                                  label: course
                                                                              .costType
                                                                              .toLowerCase() ==
                                                                          CustomStrings
                                                                              .cost_type_free
                                                                              .toLowerCase()
                                                                      ? " Enroll now"
                                                                      : null,
                                                                  onTap: () {
                                                                    Navigator.push(
                                                                        context,
                                                                        MaterialPageRoute(
                                                                            builder: (context) => PaymentScreen(
                                                                                  image_url: course.images[0].original,
                                                                                  amount: course.amount,
                                                                                  courseAuthors: authors,
                                                                                  courseName: course.name,
                                                                                  sellPrice: course.sellPrice,
                                                                                  courseType: course.costType,
                                                                                  courseId: course.id,
                                                                                )));
                                                                  },
                                                                ))
                                                    ],
                                                  ),
                                                ),
                                              )
                                            : Container();
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            )),
                      );
                    } else {
                      toast(CustomStrings.something_went_wrong);
                      printDebug(">>> COURSE DATA IS NULL");
                      return DetailedScreenShimmerView();
                    }
                  }
                  return Center(
                    child: text(
                        text: "Failed to load data",
                        fontSize: 20,
                        textColor: theme.cardColor),
                  );
                },
              ),
            ),
          ),
        ));
  }
}
