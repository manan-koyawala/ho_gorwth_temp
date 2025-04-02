import 'package:flutter/rendering.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/widgets/my_learnings_detailed/quiz_viewer.dart';
import 'package:udemy_x_ho_growth/screens/my_learnings/about_this_course_screen.dart';
import 'package:udemy_x_ho_growth/widgets/my_learnings_detailed/document_viewer.dart';
import 'package:udemy_x_ho_growth/screens/my_learnings/course_certificate_screen.dart';

class MyLearningDetailedScreen extends StatefulWidget {
  const MyLearningDetailedScreen({super.key});

  @override
  State<MyLearningDetailedScreen> createState() =>
      _MyLearningDetailedScreenState();
}

enum ContentType { video, document, quiz }

class _MyLearningDetailedScreenState extends State<MyLearningDetailedScreen>
    with text_with_button, utils {
  int selectedTab = 0;
  late List<bool> sectionExpanded;
  @override
  void initState() {
    sectionExpanded = List.generate(courseData.length, (index) => false);
    sectionExpanded[0] = true; // Ensure first section is always open initially
    super.initState();
  }

  ContentType type = ContentType.video;

  final List<Map<String, dynamic>> courseData = [
    {
      "sectionTitle": "Section 1 - Beginning Your Project",
      "lectures": [
        {"number": "1", "title": "Course Introduction", "duration": "04:53"},
        {"number": "2", "title": "Tools you need for this course", "time": "1"},
        {"number": "3", "title": "Test your initials", "questions": "5"},
      ],
    },
    {
      "sectionTitle": "Section 2 - Creating HTML and CSS",
      "lectures": [
        {"number": "4", "title": "HTML Structure", "duration": "07:30"},
        {"number": "5", "title": "Styling with CSS", "duration": "09:20"},
      ],
    },
    {
      "sectionTitle": "Section 3 - Advanced Styling",
      "lectures": [
        {"number": "6", "title": "CSS Grid & Flexbox", "duration": "10:15"},
        {"number": "7", "title": "Responsive Design", "duration": "12:40"},
      ],
    },
    {
      "sectionTitle": "Section 4- Advanced Styling",
      "lectures": [
        {"number": "6", "title": "CSS Grid & Flexbox", "duration": "10:15"},
        {"number": "7", "title": "Responsive Design", "duration": "12:40"},
        {"number": "7", "title": "Responsive Design", "duration": "12:40"},
        {"number": "7", "title": "Responsive Design", "duration": "12:40"},
        {"number": "7", "title": "Responsive Design", "duration": "12:40"},
        {"number": "7", "title": "Responsive Design", "duration": "12:40"},
        {"number": "7", "title": "Responsive Design", "duration": "12:40"},
        {"number": "7", "title": "Responsive Design", "duration": "12:40"},
        {"number": "7", "title": "Responsive Design", "duration": "12:40"},
      ],
    },
  ];
  Widget _buildLecturesList() {
    return ListView.builder(
      itemCount: courseData.length,
      itemBuilder: (context, index) {
        return _buildSection(
          courseData[index]["sectionTitle"]!,
          List<Map<String, String>>.from(courseData[index]["lectures"])
              .cast<Map<String, String>>(),
        );
      },
    );
  }

  Widget _buildMoreSection() {
    return ListView(
      children: [
        _buildMoreItem(Icons.info_outline, "About this Course", () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AboutCourseScreen(courseData: {
                "title": "Master Python Programming",
                "description": "Learn Python programming in just a few hours!",
              }),
            ),
          );
        }),
        _buildMoreItem(Icons.school, "What you'll learn", () {
          _showDialog(context, "What you'll learn", [
            "The basics of Python programming language by examples.",
            "Object-oriented programming concept (OOP).",
            "Classes, objects, inheritance, garbage collection.",
            "Advanced Python programming techniques."
          ]);
        }),
        _buildMoreItem(Icons.library_books, "Course Includes", () {
          _showDialog(context, "Course Includes", [
            "19 Total hours on-demand video",
            "Articles",
            "Full lifetime access",
            "Access on mobile, desktop, and TV",
            "Certificate of completion"
          ]);
        }),
        _buildMoreItem(Icons.info_outline, "Course Certificate", () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CourseCertificate(course: {
                "title": "Master Python Programming", // Example course data
                "description": "Learn Python programming in just a few hours!"
              }),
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

  Widget _buildSection(String title, List<Map<String, String>> lectures) {
    int sectionIndex =
        courseData.indexWhere((section) => section["sectionTitle"] == title);

    final theme = Theme.of(context);

    return CP(
      v: 16,
      h: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          inkWell(
            onTap: () {
              setState(() {
                if (sectionExpanded[sectionIndex]) {
                  sectionExpanded[sectionIndex] = false;
                } else {
                  // Otherwise, close all sections and open the tapped one
                  for (int i = 0; i < sectionExpanded.length; i++) {
                    sectionExpanded[i] = (i == sectionIndex);
                  }
                }
              });
            },
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                      color: theme.cardColor,
                    ),
                  ),
                ),
                Icon(
                  sectionExpanded[sectionIndex] ? Icons.remove : Icons.add,
                  color: theme.hintColor,
                  size: 24,
                ),
              ],
            ),
          ),
          if (sectionExpanded[sectionIndex]) ...[
            Column(
              children: lectures.map((lecture) {
                if (lecture.containsKey("duration")) {
                  return _buildLectureVideoItem(
                    int.parse(lecture["number"]!),
                    lecture["title"]!,
                    lecture["duration"]!,
                    setContentType, // Use the common helper method here
                  );
                } else if (lecture.containsKey("time")) {
                  return _buildLectureDocumentItem(
                    int.parse(lecture["number"]!),
                    lecture["title"]!,
                    lecture["time"]!,
                    setContentType, // Use the common helper method here
                  );
                } else if (lecture.containsKey("questions")) {
                  return _buildLectureQuizItem(
                    int.parse(lecture["number"]!),
                    lecture["title"]!,
                    lecture["questions"]!,
                    setContentType, // Use the common helper method here
                  );
                } else {
                  return SizedBox.shrink(); // Fallback if no known type
                }
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  void setContentType(int index) {
    ContentType newType;
    if (index == 1) {
      newType = ContentType.video;
    } else if (index == 2) {
      newType = ContentType.document;
    } else if (index == 3) {
      newType = ContentType.quiz;
    } else {
      newType = ContentType.video;
    }

    setState(() {
      type = newType;
    });
  }

  Widget _buildLectureVideoItem(
      int number, String title, String duration, Function(int) onTap) {
    final theme = Theme.of(context);

    return inkWell(
      onTap: () => onTap(number),
      child: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: ListTile(
          contentPadding: const EdgeInsets.all(0),
          leading: Text(
            "$number",
            style: TextStyle(
              color: theme.cardColor,
              fontSize: 18,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(color: theme.cardColor),
          ),
          subtitle: Text(
            "Video - $duration mins",
            style: TextStyle(color: theme.focusColor),
          ),
          trailing: Icon(Icons.play_circle_outline, color: theme.hintColor),
        ),
      ),
    );
  }

  Widget _buildLectureQuizItem(
      int number, String title, String duration, Function(int) onTap) {
    final theme = Theme.of(context);

    return inkWell(
      onTap: () => onTap(number),
      child: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: ListTile(
          contentPadding: const EdgeInsets.all(0),
          leading: Text(
            "$number",
            style: TextStyle(
              color: theme.cardColor,
              fontSize: 18,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(color: theme.cardColor),
          ),
          subtitle: Text(
            "Quiz - 5 questions",
            style: TextStyle(color: theme.focusColor),
          ),
        ),
      ),
    );
  }

  Widget _buildLectureDocumentItem(
      int number, String title, String duration, Function(int) onTap) {
    final theme = Theme.of(context);

    return inkWell(
      onTap: () => onTap(number),
      child: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: ListTile(
          contentPadding: const EdgeInsets.all(0),
          leading: Text(
            "$number",
            style: TextStyle(
              color: theme.cardColor,
              fontSize: 18,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(color: theme.cardColor),
          ),
          subtitle: Text(
            "Article",
            style: TextStyle(color: theme.focusColor),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 2,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: theme.canvasColor,
          body: Column(
            children: [
              type == ContentType.video
                  ? VideoPlayerWidget()
                  : type == ContentType.document
                      ? DocumentViewer()
                      : QuizViwer(),
              Headers(
                courseAuthors: "",
                courseName: "",
              ),
              TabBar(
                labelStyle:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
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
              Expanded(
                child: TabBarView(
                  children: [_buildLecturesList(), _buildMoreSection()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _showDialog(BuildContext context, String title, List<String> content) {
  bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: Colors.white, width: 2),
        ),
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        title: Row(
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
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: content.map((item) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  Icon(Icons.check, color: Color(0XFFFFCD00), size: 18),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: TextStyle(
                        color: isDarkMode ? Colors.white : Colors.black,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      );
    },
  );
}
