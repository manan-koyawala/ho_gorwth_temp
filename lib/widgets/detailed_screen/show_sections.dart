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
                                number: int.parse(lecture.sortNumber),
                                title: lecture.name,
                                onTap: (val) {},
                                isCompleted: false,
                                duration: lecture.duration.toString());
                          } else if (lecture.type.toLowerCase() == "docs") {
                            return ArticleSection(
                                number: int.parse(lecture.sortNumber),
                                title: lecture.name,
                                onTap: (val) {},
                                isCompleted: false,
                                duration: lecture.duration.toString());
                          } else if (lecture.type.toLowerCase() == "quiz") {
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
              widget.section.length > 5
                  ? Margin(
                      margin: const EdgeInsets.only(top: 20),
                      child: AddToCart(
                        onTap: () {
                          Navigation.pushNamedArgs(curriculumScreen, {
                            "sections": widget.section,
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
}
