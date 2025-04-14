import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/my_course_details_model.dart';
import 'package:udemy_x_ho_growth/widgets/my_learnings_detailed/quiz_section.dart';
import 'package:udemy_x_ho_growth/widgets/my_learnings_detailed/lesson_locked.dart';
import 'package:udemy_x_ho_growth/widgets/my_learnings_detailed/video_section.dart';
import 'package:udemy_x_ho_growth/widgets/my_learnings_detailed/article_section.dart';
import 'package:udemy_x_ho_growth/widgets/my_learnings_detailed/quiz_viewer_temp.dart';
import 'package:udemy_x_ho_growth/widgets/my_learnings_detailed/document_viewer_temp.dart';
import 'package:udemy_x_ho_growth/screens/my_learnings/my_learning_detailed_shimmer_effect.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_learning_details/my_learning_details_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_learning_details/my_learning_details_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_learning_details/my_learning_details_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/update_course_progress/update_course_progress_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/update_course_progress/update_course_progress_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/update_course_progress/update_course_progress_state.dart';

class MyLearningDetailedScreenTemp extends StatefulWidget {
  const MyLearningDetailedScreenTemp(
      {super.key,
      required this.course_id,
      required this.courseName,
      required this.courseAuthor,
      required this.imageUrl});

  final String course_id;
  final String courseName;
  final String courseAuthor;
  final String imageUrl;

  @override
  State<MyLearningDetailedScreenTemp> createState() =>
      _MyLearningDetailedScreenState();
}

enum ContentType { video, document, quiz }

class _MyLearningDetailedScreenState extends State<MyLearningDetailedScreenTemp>
    with text_with_button, utils {
  int selectedTab = 0;
  late List<bool> sectionExpanded;
  int? sectionIndex;
  @override
  void initState() {
    sectionIndex = 0;
    super.initState();
  }

  // * more about course
  String description = "";
  List<String> highlights = [];
  List<String> courseSkills = [];
  bool canDownloadCertificate = false;
  bool hasCertificate = false;

  List<MyCourseDetailsSection> courseSections = [];

  ContentType type = ContentType.video;
  MyCourseDetailsQuiz? quizDetails;

  String updateSectionId = "";
  String updateLessonId = "";

  // * Document download
  String contentUrl = "";
  String lessonName = "";

  bool isLessonLock = false;

  // * select lesson
  String selectLesson = "";

  // * course type slug (only recoded batch progress update)
  String course_type_slug = "";

  onSectionSelect(String sN, String lN) {
    setState(() {
      selectLesson = "${sN}_$lN";
    });
  }

  // * gives section_name_lesson_name equals
  bool getLessonSelected(String sN, String lN) {
    return selectLesson == "${sN}_$lN";
  }

  onDocumentDownload() {
    updateProgress();
    Navigation.pushNamedArgs(readDocumentScreen, {
      "contentUrl": contentUrl,
      "courseName": widget.courseName,
      "lessonName": lessonName,
    });
    context.read<UpdateCourseProgressBloc>().add(UpdateCourseProgressLoadEvent(
        courseId: widget.course_id,
        sectionId: updateSectionId,
        lessonId: updateLessonId));
    printDebug(
        ">>> Document download details Url $contentUrl lessonName $lessonName");
  }

  onLessonClicked(
      int val, MyCourseDetailsSection s, MyCourseDetailsLesson lesson) {
    onSectionSelect(s.name, lesson.name);
    ContentType newType;
    if (lesson.type == CustomStrings.lesson_type_video) {
      newType = ContentType.video;
      chnageVideoDetails(lesson);
    } else if (lesson.type == CustomStrings.lesson_type_quiz) {
      newType = ContentType.quiz;
      changeQuizDetails(lesson);
    } else if (lesson.type == CustomStrings.lesson_type_docs) {
      changeDocumentDetails(lesson);
      newType = ContentType.document;
    } else {
      newType = ContentType.video;
    }
    setState(() {
      type = newType;
    });
  }

  changeQuizDetails(MyCourseDetailsLesson lesson) {
    setState(() {
      isLessonLock = lesson.isLock;
      quizDetails = lesson.quiz;
      updateLessonId = lesson.id;
      updateSectionId = lesson.sectionId;
    });
  }

  changeDocumentDetails(MyCourseDetailsLesson lesson) {
    setState(() {
      isLessonLock = lesson.isLock;
      contentUrl = lesson.contentUrl;
      lessonName = lesson.name;
      updateLessonId = lesson.id;
      updateSectionId = lesson.sectionId;
    });
  }

  chnageVideoDetails(MyCourseDetailsLesson lesson) {
    setState(() {
      isLessonLock = lesson.isLock;
      contentUrl = lesson.contentUrl;
      updateLessonId = lesson.id;
      updateSectionId = lesson.sectionId;
    });
    context.read<UpdateCourseProgressBloc>().add(UpdateCourseProgressLoadEvent(
        courseId: widget.course_id,
        sectionId: updateSectionId,
        lessonId: updateLessonId));

    updateProgress();
  }

  // video and document
  void updateProgress() {
    printDebug(">>> course type slug $course_type_slug");
    if (course_type_slug == CustomStrings.recorded_course_slug) {
      printDebug(
          ">>> update progress called sectionID $updateSectionId lessonId $updateLessonId");
      int sectionIndex =
          courseSections.indexWhere((s) => s.id == updateSectionId);
      if (sectionIndex == -1) return;

      int lessonIndex = courseSections[sectionIndex]
          .lessons
          .indexWhere((lesson) => lesson.id == updateLessonId);
      if (lessonIndex == -1) return;

      List<MyCourseDetailsLesson> updatedLessons =
          List.from(courseSections[sectionIndex].lessons);
      updatedLessons[lessonIndex] =
          updatedLessons[lessonIndex].copyWith(completed: true);

      bool allLessonsCompleted =
          updatedLessons.every((lesson) => lesson.completed);

      setState(() {
        courseSections[sectionIndex] = courseSections[sectionIndex].copyWith(
          completed: allLessonsCompleted,
          lessons: updatedLessons,
        );
      });
    } else {
      printDebug(">>> Not a recorded course");
    }
  }

  @override
  void dispose() {
    CommonLoader.dismissLoader();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 2,
      child: Container(
        color: Colors.black,
        child: SafeArea(
          child: Scaffold(
            backgroundColor: theme.canvasColor,
            body: BlocProvider(
              create: (context) => MyCourseDetailsBloc()
                ..add(MyCourseDetailsLoadEvent(course_id: widget.course_id)),
              child: BlocConsumer<UpdateCourseProgressBloc,
                  UpdateCourseProgressState>(
                listener: (context, state) {
                  if (state is UpdateCourseProgressLoadedState) {
                    if (state.updateCourseProgressModel.upsertCourseProgress ==
                        "true") {
                      printDebug(">>> progress updated");
                    } else {
                      printDebug(">>> failed to update progress");
                    }
                  }
                },
                builder: (context, state) {
                  return BlocConsumer<MyCourseDetailsBloc,
                      MyCourseDetailsState>(
                    listener: (context, state) {},
                    builder: (context, state) {
                      if (state is MyCourseDetailsLoadingState) {
                        printDebug(">>> Loading... My course details");
                        return MyLearningDetailsScreenShimmerEffect();
                      } else if (state is MyCourseDetailsLoadedState) {
                        printDebug(">>> GOT THE DATA");
                        List<MyCourseDetailsRecords> myCourseDetailsModel =
                            state.myCourseDetailsModel.getStudentCourses;
                        // * There are not data for courses
                        if (myCourseDetailsModel.isEmpty) {
                          return text(
                              text: "No course data found",
                              fontSize: 20,
                              textColor: theme.cardColor);
                        }

                        course_type_slug = myCourseDetailsModel[0]
                            .courseDetails
                            .courseType
                            .slug;
                        courseSections =
                            myCourseDetailsModel[0].courseDetails.sections;

                        for (var section in courseSections) {
                          section.lessons.sort((a, b) => int.parse(a.sortNumber)
                              .compareTo(int.parse(b.sortNumber)));
                        }

                        description =
                            myCourseDetailsModel[0].courseDetails.description;
                        highlights = myCourseDetailsModel[0]
                            .courseDetails
                            .highlights
                            .map((e) => e.highlightText)
                            .toList();

                        courseSkills = myCourseDetailsModel[0]
                            .courseDetails
                            .courseSkills
                            .map((e) => e.name)
                            .toList();

                        canDownloadCertificate =
                            myCourseDetailsModel[0].allowCertificateDownload;

                        hasCertificate = myCourseDetailsModel[0]
                            .courseDetails
                            .hasCertificate;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomAppBar(
                              showBack: true,
                            ),
                            isLessonLock
                                ? LessonLocked(url: widget.imageUrl)
                                : type == ContentType.video
                                    ? VideoPlayerWidget()
                                    : type == ContentType.document
                                        ? DocumentViewerTemp(
                                            onTap: () => onDocumentDownload(),
                                            url: widget.imageUrl,
                                          )
                                        : QuizViwerTemp(
                                            url: widget.imageUrl,
                                            onTap: () {
                                              Navigation.pushNamedArgs(
                                                  quizRulesScreenTemp, {
                                                "quiz": quizDetails,
                                                "courseId": widget.course_id,
                                                "sectionId": updateSectionId,
                                                "lessonId": updateLessonId,
                                              });
                                            },
                                          ),
                            Headers(
                              courseName: widget.courseName,
                              courseAuthors: widget.courseAuthor,
                            ),
                            TabBar(
                              labelStyle: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w700),
                              splashFactory: NoSplash.splashFactory,
                              indicatorColor: theme.hintColor,
                              labelColor: theme.cardColor,
                              indicatorSize: TabBarIndicatorSize.tab,
                              indicatorWeight: 1,
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              dividerColor: Colors.transparent,
                              unselectedLabelColor: theme.focusColor,
                              tabs: [
                                Tab(text: CustomStrings.lecturesL),
                                Tab(text: CustomStrings.more),
                              ],
                            ),
                            sizeH10(),
                            Expanded(
                              child: TabBarView(
                                children: [
                                  // * course sections
                                  ListView(
                                    children: [
                                      if (courseSections.isEmpty)
                                        CP(
                                          v: 50,
                                          child: text(
                                              maxLines: 2,
                                              text: CustomStrings
                                                  .no_lessons_found,
                                              fontSize: 20,
                                              textAlign: TextAlign.center,
                                              fontWeight: 7,
                                              textColor: theme.cardColor),
                                        )
                                      else
                                        ...courseSections.map((s) {
                                          int currentIndex =
                                              courseSections.indexOf(s);

                                          return Column(
                                            children: [
                                              inkWell(
                                                onTap: () {
                                                  setState(() {
                                                    if (sectionIndex ==
                                                        currentIndex) {
                                                      sectionIndex = null;
                                                    } else {
                                                      sectionIndex =
                                                          currentIndex;
                                                    }
                                                  });
                                                },
                                                child: CP(
                                                  v: 8,
                                                  h: 16,
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          "${CustomStrings.section} ${currentIndex + 1} - ${s.name}",
                                                          style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            color:
                                                                theme.cardColor,
                                                          ),
                                                        ),
                                                      ),
                                                      sizeW10(),
                                                      Icon(
                                                        sectionIndex ==
                                                                currentIndex
                                                            ? Icons.remove
                                                            : Icons.add,
                                                        color: theme.hintColor,
                                                        size: 24,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              if (sectionIndex ==
                                                  currentIndex) ...[
                                                Column(
                                                  children:
                                                      s.lessons.map((lesson) {
                                                    if (lesson.type
                                                            .toLowerCase() ==
                                                        "video") {
                                                      return DetailsVideoSection(
                                                        isLock: lesson.isLock,
                                                        isSelected:
                                                            getLessonSelected(
                                                                s.name,
                                                                lesson.name),
                                                        isCompleted:
                                                            lesson.completed,
                                                        number: int.parse(
                                                            lesson.sortNumber),
                                                        title: lesson.name,
                                                        onTap: (val) =>
                                                            onLessonClicked(
                                                                val, s, lesson),
                                                        duration: lesson
                                                            .duration
                                                            .toInt(),
                                                      );
                                                    } else if (lesson.type
                                                            .toLowerCase() ==
                                                        "docs") {
                                                      return DetailsArticleSection(
                                                          isLock: lesson.isLock,
                                                          isSelected:
                                                              getLessonSelected(
                                                                  s.name,
                                                                  lesson.name),
                                                          isCompleted:
                                                              lesson.completed,
                                                          number: int.parse(
                                                              lesson
                                                                  .sortNumber),
                                                          title: lesson.name,
                                                          onTap: (val) =>
                                                              onLessonClicked(
                                                                  val,
                                                                  s,
                                                                  lesson),
                                                          duration: lesson
                                                              .duration
                                                              .toString());
                                                    } else if (lesson.type
                                                            .toLowerCase() ==
                                                        "quiz") {
                                                      return DetailsQuizSection(
                                                          isLock: lesson.isLock,
                                                          isSelected:
                                                              getLessonSelected(
                                                                  s.name,
                                                                  lesson.name),
                                                          hasTimeLimit: lesson
                                                              .quiz!
                                                              .hasTimeLimit,
                                                          duration: lesson
                                                              .quiz!.duration
                                                              .toInt(),
                                                          isCompleted:
                                                              lesson.completed,
                                                          number: int.parse(
                                                              lesson
                                                                  .sortNumber),
                                                          title: lesson.name,
                                                          onTap: (val) =>
                                                              onLessonClicked(
                                                                  val,
                                                                  s,
                                                                  lesson));
                                                    } else {
                                                      return SizedBox.shrink();
                                                    }
                                                  }).toList(),
                                                ),
                                              ],
                                            ],
                                          );
                                        }),
                                    ],
                                  ),
                                  // * course details
                                  _buildMoreSection(),
                                ],
                              ),
                            ),
                          ],
                        );
                      } else if (state is MyCourseDetailsNoInternetState) {
                        toast(CustomStrings.no_internet);
                      } else if (state is MyCourseDetailsErrorState) {
                        toast(CustomStrings.something_went_wrong);
                      }
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            text(
                                text: CustomStrings.err_course_details_load,
                                fontSize: 20,
                                textColor: theme.cardColor),
                            sizeH25(),
                            ThemeButton(
                              w: getScreenWidth(context) * .5,
                              onTap: () {
                                context.read<MyCourseDetailsBloc>().add(
                                    MyCourseDetailsLoadEvent(
                                        course_id: widget.course_id));
                              },
                              label: "Retry",
                              h: 55,
                              borderRadius: 20,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMoreSection() {
    return ListView(
      children: [
        _buildMoreItem(Icons.info_outline, "About this Course", () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AboutCourseScreen(
                description: description,
              ),
            ),
          );
        }),
        _buildMoreItem(Icons.school, "What you'll learn", () {
          _showDialog(context, "What you'll learn", highlights);
        }),
        _buildMoreItem(Icons.library_books, "Skills covered", () {
          _showDialog(context, "Skills covered", courseSkills);
        }),
        if (hasCertificate)
          _buildMoreItem(Icons.info_outline, "Course Certificate", () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CourseCertificate(
                  canDownloadCertificate: canDownloadCertificate,
                  courseId: widget.course_id,
                  courseName: widget.courseName,
                ),
              ),
            );
          }),
        _buildMoreItem(
          Icons.share,
          "Share this Course",
          () {},
        ),
      ],
    );
  }

  Widget _buildMoreItem(IconData icon, String title, VoidCallback onTap) {
    final theme = Theme.of(context);

    return inkWell(
      onTap: onTap,
      child: ListTile(
        leading: Icon(
          icon,
          color: theme.cardColor,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: theme.cardColor,
          ),
        ),
      ),
    );
  }

  void _showDialog(BuildContext context, String title, List<String> content) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: Colors.white, width: 2),
          ),
          backgroundColor: isDarkMode ? Colors.black : Colors.white,
          child: IntrinsicHeight(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: getScreenHeight(context) * 0.35,
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Title & Close Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            color: isDarkMode ? Colors.white : Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Icon(
                            Icons.close,
                            color: isDarkMode ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    content.isNotEmpty
                        ? Flexible(
                            child: Scrollbar(
                              thumbVisibility: true,
                              radius: Radius.circular(10),
                              thickness: 4,
                              child: SingleChildScrollView(
                                child: Column(
                                  children: content.map((item) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4.0),
                                      child: Row(
                                        children: [
                                          Icon(Icons.check,
                                              color: Color(0XFFFFCD00),
                                              size: 18),
                                          SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              item,
                                              style: TextStyle(
                                                color: isDarkMode
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                          )
                        : SizedBox(),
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
