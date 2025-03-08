import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/course_details_model.dart';

class ShowSections extends StatefulWidget {
  const ShowSections({super.key, required this.section});

  final List<CoursePreviewSection> section;

  @override
  State<ShowSections> createState() => _ShowSectionsState();
}

class _ShowSectionsState extends State<ShowSections>
    with text_with_button, utils {
  int? sectionIndex; // Track the index of the expanded section

  @override
  void initState() {
    super.initState();
    sectionIndex = 0; // Ensure the first section is always open initially
  }

  @override
  Widget build(BuildContext context) {
    int more = widget.section.length - 5;

    final theme = Theme.of(context);
    return widget.section.isEmpty
        ? Container()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              text(
                text: CustomStrings.header_curriculum,
                fontSize: 20,
                fontWeight: 7,
                textColor: theme.cardColor,
              ),
              sizeH10(),
              ...widget.section.take(5).map((s) {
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
                                s.name,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.normal,
                                  color: theme.cardColor,
                                ),
                              ),
                            ),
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
                            return _buildLectureVideoItem(
                                int.parse(lecture.sortNumber),
                                lecture.name,
                                lecture.duration.toString(),
                                (val) {});
                          } else if (lecture.type.toLowerCase() == "docs") {
                            return _buildLectureDocumentItem(
                              int.parse(lecture.sortNumber),
                              lecture.name,
                              lecture.duration.toString(),
                              (val) {},
                            );
                          } else if (lecture.type.toLowerCase() == "quiz") {
                            return _buildLectureQuizItem(
                              int.parse(lecture.sortNumber),
                              lecture.name,
                              (val) {},
                            );
                          } else {
                            return SizedBox.shrink();
                          }
                        }).toList(),
                      ),
                    ],
                  ],
                );
              }),
              widget.section.length > 5
                  ? Margin(
                      margin: const EdgeInsets.only(top: 20),
                      child: AddToCart(
                        onTap: () {
                          Navigation.pushNamedArgs(curriculumScreen, {
                            "sections": sections,
                            "length": "length",
                          });
                        },
                        label:
                            "$more ${more == 1 ? CustomStrings.more_section : CustomStrings.more_sections}",
                      ),
                    )
                  : Container()
            ],
          );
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

  Widget _buildLectureQuizItem(int number, String title, Function(int) onTap) {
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
          trailing: Icon(Icons.quiz, color: theme.hintColor),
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
          trailing: Icon(Icons.description, color: theme.hintColor),
        ),
      ),
    );
  }
}
