import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/course_details_model.dart';

class CurriculumScreen extends StatefulWidget {
  const CurriculumScreen(
      {super.key, required this.section, required this.length});
  final List<CoursePreviewSection> section;
  final String length;

  @override
  State<CurriculumScreen> createState() => _CurriculumScreenState();
}

class _CurriculumScreenState extends State<CurriculumScreen>
    with text_with_button, utils {
  int? sectionIndex; // Track the index of the expanded section

  @override
  void initState() {
    super.initState();
    sectionIndex = 0; // Ensure the first section is always open initially
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              CustomAppBar(
                showBack: true,
                title: CustomStrings.header_curriculum,
              ),
              CP(
                h: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizeH10(),
                    ...widget.section.map((s) {
                      int currentIndex = widget.section.indexOf(s);

                      return Column(
                        children: [
                          inkWell(
                            onTap: () {
                              setState(() {
                                if (sectionIndex == currentIndex) {
                                  sectionIndex = null;
                                } else {
                                  sectionIndex = currentIndex;
                                }
                              });
                            },
                            child: CP(
                              v: 8,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      "${CustomStrings.section} ${currentIndex + 1} - ${s.name}",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.normal,
                                        color: theme.cardColor,
                                      ),
                                    ),
                                  ),
                                  sizeW10(),
                                  Icon(
                                    sectionIndex == currentIndex
                                        ? Icons.remove
                                        : Icons.add,
                                    color: theme.hintColor,
                                    size: 24,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (sectionIndex == currentIndex) ...[
                            Column(
                              children: s.lessons.map((lecture) {
                                if (lecture.type.toLowerCase() == "video") {
                                  return VideoSection(
                                      isCompleted: false,
                                      number: int.parse(lecture.sortNumber),
                                      title: lecture.name,
                                      onTap: (val) {},
                                      duration: lecture.duration.toString());
                                } else if (lecture.type.toLowerCase() ==
                                    "docs") {
                                  return ArticleSection(
                                      isCompleted: false,
                                      number: int.parse(lecture.sortNumber),
                                      title: lecture.name,
                                      onTap: (val) {},
                                      duration: lecture.duration.toString());
                                } else if (lecture.type.toLowerCase() ==
                                    "quiz") {
                                  return QuizSection(
                                      isCompleted: false,
                                      number: int.parse(lecture.sortNumber),
                                      title: lecture.name,
                                      onTap: (val) {});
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
