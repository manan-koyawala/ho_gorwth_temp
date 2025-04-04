import 'dart:io';
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:udemy_x_ho_growth/models/my_course_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_loader.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_course/my_course_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_course/my_course_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_course/my_course_event.dart';
import 'package:udemy_x_ho_growth/screens/my_learnings/my_learning_shimmer_effect.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/download_certificate/download_certificate_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/download_certificate/download_certificate_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/download_certificate/download_certificate_state.dart';

class MyLearningsScreen extends StatefulWidget {
  const MyLearningsScreen({super.key});

  @override
  State<MyLearningsScreen> createState() => _MyLearningsScreenState();
}

class _MyLearningsScreenState extends State<MyLearningsScreen>
    with text_with_button, utils {
  List<String> categoriesList = [
    CustomStrings.all,
    CustomStrings.ongoing,
    CustomStrings.completed,
  ];
  int currentIndex = 0;
  changeIndex(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  String courseName = "";
  changeCourseName(String name) {
    setState(() {
      courseName = name;
    });
  }

  MyCourseModel? model;

  List<MyCourseRecords> allMyCourses = [];

  List<MyCourseRecords> ongoingMyCourses = [];

  List<MyCourseRecords> completedMyCourses = [];

  @override
  void initState() {
    allMyCourses.clear();
    ongoingMyCourses.clear();
    completedMyCourses.clear();
    CommonSharedPreferences.setShowMyLearning(false);
    super.initState();
  }

  downloadCertificate(String course_name, String course_id) async {
    PermissionStatus permission =
        await Permission.manageExternalStorage.request();
    if (!permission.isGranted) {
      printDebug(">>> Permission denied");
      toast(CustomStrings.permission_desined, toastLength: Toast.LENGTH_LONG);
      return;
    } else {
      changeCourseName(course_name);
      context
          .read<DownloadCertificateBloc>()
          .add(DownloadCertificateLoadEvent(course_id: course_id));
    }
  }

  convertToPdf(String courseName, String base64Data) async {
    try {
      var bytes = base64Decode(base64Data);

      Directory _directory = Directory("");
      if (Platform.isAndroid) {
        _directory = Directory(CustomStrings.certificate_download_path);
      } else {
        _directory = await getApplicationDocumentsDirectory();
      }

      final exPath = _directory.path;
      printDebug(">>> Saved Path: $exPath");
      await Directory(exPath).create(recursive: true);

      final String path = exPath;
      File file = File('$path/$courseName.pdf');
      await file.writeAsBytes(bytes);
      toast(CustomStrings.certificate_downloaded,
          toastLength: Toast.LENGTH_LONG);
    } catch (e) {
      toast(CustomStrings.err_certificate_download,
          toastLength: Toast.LENGTH_LONG);
      printDebug(">>> Error saving PDF: $e");
    }
  }

  onCourseCliked(String courseId, String courseName, String courseAuthor,
      String imageUrl) {
    printDebug(">>> Ontap called courseid $courseId");
    Navigation.pushNamedArgs(myLearningDetailedScreenTemp, {
      "courseId": courseId,
      "courseName": courseName,
      "courseAuthor": courseAuthor,
      "imageUrl": imageUrl,
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    context.read<ButtonTabCubit>().resetButtonTab();

    return BlocProvider<MyCourseBloc>(
      create: (context) => MyCourseBloc()..add(MyCourseLoadEvent()),
      child: BlocConsumer<DownloadCertificateBloc, DownloadCertificateState>(
        listener: (context, state) {
          if (state is DownloadCertificateLoadingState) {
            CommonLoader.showLoader();
            printDebug(">>> Loading...");
          } else if (state is DownloadCertificateLoadedState) {
            CommonLoader.dismissLoader();
            printDebug(">>> GOT THE DATA");
            // printDebug(
            //     ">>> ${state.downloadCertificateModel.downloadCertificate}");
            if (state.downloadCertificateModel.downloadCertificate.isNotEmpty) {
              convertToPdf(courseName,
                  state.downloadCertificateModel.downloadCertificate);
            } else {
              toast(CustomStrings.something_went_wrong);
              printDebug(">>> EMTPY CERTIFICATE DATA");
            }
          } else if (state is DownloadCertificateNoInternetState) {
            CommonLoader.dismissLoader();
            toast(CustomStrings.no_internet);
          } else if (state is DownloadCertificateErrorState) {
            CommonLoader.dismissLoader();
            toast(CustomStrings.something_went_wrong);
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Scaffold(
              backgroundColor: theme.canvasColor,
              body: BlocConsumer<MyCourseBloc, MyCourseState>(
                listener: (context, state) {},
                builder: (context, state) {
                  if (state is MyCourseLoadingState) {
                    printDebug(">>> MY COURSE LOADING...");
                    return MyLearningScreenShimmerEffect();
                  } else if (state is MyCourseLoadedState) {
                    final myCourse = state.myCourseModel.getStudentCourses;

                    if (myCourse != null && allMyCourses.isEmpty) {
                      allMyCourses = myCourse;
                      for (var record in myCourse) {
                        if (record.status ==
                            CustomStrings.mycourse_state_in_progress) {
                          ongoingMyCourses.add(record);
                        }
                        if (record.status ==
                            CustomStrings.mycourse_state_completed) {
                          completedMyCourses.add(record);
                        }
                      }

                      printDebug(">>>MY COURSES ${myCourse.length}");
                      printDebug(
                          ">>>ONGOING COURSES ${ongoingMyCourses.length}");
                      printDebug(
                          ">>>COMPLETED COURSES ${completedMyCourses.length}");
                    }

                    // * No courses
                    if (myCourse == null || myCourse.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            text(
                                text: CustomStrings.no_course_here,
                                fontSize: 25,
                                textColor: theme.cardColor,
                                fontWeight: 7),
                            sizeH10(),
                            text(
                              maxLines: 2,
                              text: CustomStrings.no_course_here_sublabel,
                              fontSize: 16,
                              textAlign: TextAlign.center,
                              textColor: theme.cardColor,
                            ),
                            sizeH(20),
                            ThemeButton(
                              onTap: () {
                                context.read<DashboardCubit>().resetIndicator();
                              },
                              label: "Explore courses",
                              w: getScreenWidth(context) / 2,
                              borderRadius: 20,
                            )
                          ],
                        ),
                      );
                    }

                    return RemoveScrollViewColor(
                        child: CP(
                      h: 16,
                      v: 16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomAppBar(
                            title: CustomStrings.my_courses,
                            showCart: false,
                          ),
                          sizeH10(),
                          // * button tab
                          ButtonTab(
                            listValue: categoriesList,
                            backgroundColor: theme.canvasColor,
                            textColorActive: theme.splashColor,
                            textColorInActive: theme.cardColor,
                            onIndexChanged: (value) {
                              changeIndex(value);
                            },
                            inActiveBorderColor: CustomColors.primaryColor,
                            currentIndex: currentIndex,
                            fontWeight: 5,
                            textSize: 14,
                            height: 40,
                            padding: const EdgeInsets.symmetric(horizontal: 25),
                            inActiveBackgroundColor: CustomColors.primaryColor,
                          ),

                          sizeH(10),
                          currentIndex == 0
                              ? Expanded(
                                  child: ListView(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizeH(15),
                                        text(
                                            text: CustomStrings.my_courses,
                                            fontSize: 26,
                                            fontWeight: 7,
                                            textColor: theme.cardColor),
                                        sizeH25(),
                                        ListView.builder(
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemCount: myCourse.length,
                                          itemBuilder: (context, index) {
                                            final course = myCourse[index];
                                            String authors = course
                                                .courseDetails.mentor
                                                .map((m) => m.fullName)
                                                .join(" | ");

                                            return MyLearningProductView(
                                                allowCertificateDownload: course
                                                    .allowCertificateDownload,
                                                label:
                                                    course.courseDetails.name,
                                                sub_label: authors,
                                                image_url: course.courseDetails
                                                    .images[0].original,
                                                onCertificateClick: () =>
                                                    downloadCertificate(
                                                        course
                                                            .courseDetails.name,
                                                        course.courseId),
                                                showCertificateButton:
                                                    course.status ==
                                                        CustomStrings
                                                            .mycourse_state_completed,
                                                showProgress: course.status ==
                                                    CustomStrings
                                                        .mycourse_state_in_progress,
                                                showEntrolled: course.status ==
                                                    CustomStrings
                                                        .mycourse_state_enrolled,
                                                progress: course.courseDetails
                                                    .progressPercentage,
                                                onTap: () {
                                                  onCourseCliked(
                                                      course.courseId,
                                                      myCourse[index]
                                                          .courseDetails
                                                          .name,
                                                      authors,
                                                      course.courseDetails
                                                          .images[0].original);
                                                },
                                                heroTag: 'mycourses$index');
                                          },
                                        )
                                      ],
                                    )
                                  ],
                                ))
                              : currentIndex == 1
                                  ? Expanded(
                                      child: ListView(
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            sizeH(15),
                                            text(
                                                text: CustomStrings.my_courses,
                                                fontSize: 26,
                                                fontWeight: 7,
                                                textColor: theme.cardColor),
                                            sizeH25(),
                                            ListView.builder(
                                              physics:
                                                  NeverScrollableScrollPhysics(),
                                              shrinkWrap: true,
                                              itemCount:
                                                  ongoingMyCourses.length,
                                              itemBuilder: (context, index) {
                                                final course =
                                                    ongoingMyCourses[index];
                                                String authors = course
                                                    .courseDetails.mentor
                                                    .map((m) => m.fullName)
                                                    .join(" | ");

                                                return MyLearningProductView(
                                                    allowCertificateDownload: course
                                                        .allowCertificateDownload,
                                                    label: course
                                                        .courseDetails.name,
                                                    sub_label: authors,
                                                    image_url: course
                                                        .courseDetails
                                                        .images[0]
                                                        .original,
                                                    onCertificateClick:
                                                        () =>
                                                            downloadCertificate(
                                                                course.courseDetails
                                                                    .name,
                                                                course
                                                                    .courseId),
                                                    showCertificateButton: course
                                                            .status ==
                                                        CustomStrings
                                                            .mycourse_state_completed,
                                                    showProgress: course
                                                            .status ==
                                                        CustomStrings
                                                            .mycourse_state_in_progress,
                                                    showEntrolled: course
                                                            .status ==
                                                        CustomStrings
                                                            .mycourse_state_enrolled,
                                                    progress: course
                                                        .courseDetails
                                                        .progressPercentage,
                                                    onTap: () {
                                                      onCourseCliked(
                                                        course.courseId,
                                                        myCourse[index]
                                                            .courseDetails
                                                            .name,
                                                        authors,
                                                        course.courseDetails
                                                            .images[0].original,
                                                      );
                                                    },
                                                    heroTag: 'mycourses$index');
                                              },
                                            )
                                          ],
                                        )
                                      ],
                                    ))
                                  : Expanded(
                                      child: ListView(
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            sizeH(15),
                                            text(
                                                text: CustomStrings.my_courses,
                                                fontSize: 26,
                                                fontWeight: 7,
                                                textColor: theme.cardColor),
                                            sizeH25(),
                                            ListView.builder(
                                              physics:
                                                  NeverScrollableScrollPhysics(),
                                              shrinkWrap: true,
                                              itemCount:
                                                  completedMyCourses.length,
                                              itemBuilder: (context, index) {
                                                final course =
                                                    completedMyCourses[index];
                                                String authors = course
                                                    .courseDetails.mentor
                                                    .map((m) => m.fullName)
                                                    .join(" | ");

                                                return MyLearningProductView(
                                                    allowCertificateDownload: course
                                                        .allowCertificateDownload,
                                                    label: course
                                                        .courseDetails.name,
                                                    sub_label: authors,
                                                    image_url: course
                                                        .courseDetails
                                                        .images[0]
                                                        .original,
                                                    onCertificateClick:
                                                        () =>
                                                            downloadCertificate(
                                                                course.courseDetails
                                                                    .name,
                                                                course
                                                                    .courseId),
                                                    showCertificateButton: course
                                                            .status ==
                                                        CustomStrings
                                                            .mycourse_state_completed,
                                                    showProgress: course
                                                            .status ==
                                                        CustomStrings
                                                            .mycourse_state_in_progress,
                                                    showEntrolled: course
                                                            .status ==
                                                        CustomStrings
                                                            .mycourse_state_enrolled,
                                                    progress: course
                                                        .courseDetails
                                                        .progressPercentage,
                                                    onTap: () {
                                                      onCourseCliked(
                                                        course.courseId,
                                                        myCourse[index]
                                                            .courseDetails
                                                            .name,
                                                        authors,
                                                        course.courseDetails
                                                            .images[0].original,
                                                      );
                                                    },
                                                    heroTag: 'mycourses$index');
                                              },
                                            )
                                          ],
                                        )
                                      ],
                                    ))
                        ],
                      ),
                    ));
                  } else if (state is MyCourseErrorState) {
                    printDebug(">>> MY COURSE ERROR ${state.errorMessage}");
                    toast(CustomStrings.something_went_wrong);
                    return MyLearningScreenShimmerEffect();
                  } else if (state is MyCourseNoInternetState) {
                    toast(CustomStrings.no_internet);
                    return Center(
                      child:
                          text(text: CustomStrings.no_internet, fontSize: 20),
                    );
                  }
                  printDebug(">>> MY COURSE NOTHING TO SHOW");
                  return MyLearningScreenShimmerEffect();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
