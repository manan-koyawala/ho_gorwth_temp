import '../../utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/course_details_model.dart';

class Instructor extends StatelessWidget with text_with_button, utils {
  const Instructor({super.key, required this.instructors});

  final List<Mentor> instructors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    printDebug(">>> INSTRUCTOR LENGTH ${instructors.length}");
    // printDebug(">>> INSTRUCTOR LENGTH ${instructors.}");
    return ListView(
      padding: const EdgeInsets.all(0),
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: [
        text(
            text: "Instructor(s)",
            fontSize: 20,
            fontWeight: 5,
            textColor: theme.cardColor),
        ...instructors.map((instructor) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sizeH(10),
              text(
                text: instructor.fullName,
                fontSize: 16,
                textColor: theme.cardColor,
                fontWeight: 5,
              ),
              text(
                text: instructor.email,
                fontSize: 16,
                textColor: theme.focusColor,
              ),
              sizeH(5),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: theme.focusColor,
                      borderRadius: radius(80),
                    ),
                    child: ClipRRect(
                      borderRadius: radius(80),
                      child: CachedImageViewer(
                          image_url: instructor.userProfile.isEmpty
                              ? ""
                              : instructor.userProfile[0].image_url),
                    ),
                  ),
                  sizeW(15),
                  Expanded(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sizeH(5),
                      text(
                        text: "4.4 Instructor rating",
                        fontSize: 14,
                        textColor: theme.cardColor,
                      ),
                      text(
                        text: "2991 Reviews",
                        fontSize: 14,
                        textColor: theme.cardColor,
                      ),
                      text(
                        text: "65219 Students",
                        fontSize: 14,
                        textColor: theme.cardColor,
                      ),
                      text(
                        text: "11 Courses",
                        fontSize: 14,
                        textColor: theme.cardColor,
                      ),
                    ],
                  ))
                ],
              ),
              sizeH(15),
              text(
                  text: instructor.userProfile.isEmpty
                      ? ""
                      : instructor.userProfile[0].description,
                  fontSize: 14,
                  textColor: theme.cardColor),
            ],
          );
        })
      ],
    );
  }
}
