import '../../utilities/package_export.dart';
import 'package:udemy_x_ho_growth/controllers/cubit/expansion_cubit.dart';

List<Section> sections = [
  Section(
    id: 1,
    title: "Beginning Your Project and Making Web Graphics",
    content: [
      Content(
        id: 1,
        label: "Course Introduction",
        length: "04:53",
      ),
      Content(
        id: 2,
        label: "Tools you need of this course",
        length: "01:12",
      ),
      Content(
        id: 3,
        label: "Introduction to HTML and CSS",
        length: "08:45",
      ),
    ],
  ),
  Section(
    id: 2,
    title: "Creating HTML and CSS for Web Layout",
    content: [
      Content(
        id: 4,
        label:
            "Adding the starter files to your project adding more content to show reponsiveness",
        length: "04:53",
      ),
      Content(
        id: 5,
        label: "Linking CSS files to an HTML files",
        length: "01:12",
      ),
    ],
  ),
  Section(
    id: 3,
    title: "Working with CSS Media Queries",
    content: [
      Content(
        id: 6,
        label: "Introduction",
        length: "04:53",
      ),
      Content(
        id: 7,
        label: "Review the Project Files",
        length: "01:12",
      ),
      Content(
        id: 8,
        label: "Project Files",
        length: "08:45",
      ),
    ],
  ),
  Section(
    id: 4,
    title: "Working with CSS Media Queries",
    content: [
      Content(
        id: 6,
        label: "Introduction",
        length: "04:53",
      ),
      Content(
        id: 7,
        label: "Review the Project Files",
        length: "01:12",
      ),
      Content(
        id: 8,
        label: "Project Files",
        length: "08:45",
      ),
    ],
  ),
  Section(
    id: 5,
    title: "Working with CSS Media Queries",
    content: [
      Content(
        id: 6,
        label: "Introduction",
        length: "04:53",
      ),
      Content(
        id: 7,
        label: "Review the Project Files",
        length: "01:12",
      ),
      Content(
        id: 8,
        label: "Project Files",
        length: "08:45",
      ),
    ],
  ),
  Section(
    id: 6,
    title: "Working with CSS Media Queries",
    content: [
      Content(
        id: 6,
        label: "Introduction",
        length: "04:53",
      ),
      Content(
        id: 7,
        label: "Review the Project Files",
        length: "01:12",
      ),
      Content(
        id: 8,
        label: "Project Files",
        length: "08:45",
      ),
    ],
  ),
];

class Curriculum extends StatelessWidget with text_with_button, utils {
  Curriculum({
    super.key,
  });
  String length = "8 sections · 33 lectures · 3h 23m total length";

  @override
  Widget build(BuildContext context) {
    context.read<ExpansionCubit>().resetIndex();

    final theme = Theme.of(context);
    int more = sections.length - 5;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(
          text: CustomStrings.header_curriculum,
          fontSize: 20,
          fontWeight: 7,
          textColor: theme.cardColor,
        ),
        sizeH10(),
        text(
          text:
              "8 ${CustomStrings.sections} · 33 ${CustomStrings.lectures} · 3h 23m ${CustomStrings.total_length}",
          fontSize: 14,
          textColor: theme.focusColor,
          softWrap: true,
        ),
        BlocBuilder<ExpansionCubit, int>(
          builder: (context, state) {
            return ListView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                ...List.from(sections.take(5)).asMap().map((index, section) {
                  return MapEntry(
                    index,
                    ExpansionTileWidget(
                      key: Key("builder $state"),
                      section: section,
                      initiallyExpanded: index == state,
                      onExpansionChanged: (newState) {
                        if (newState) {
                          context.read<ExpansionCubit>().changeIndex(index);
                        } else {
                          context.read<ExpansionCubit>().resetIndex();
                        }
                      },
                    ),
                  );
                }).values
              ],
            );
          },
        ),
        sections.length > 5
            ? Margin(
                margin: const EdgeInsets.only(top: 20),
                child: AddToCart(
                  onTap: () {
                    Navigation.pushNamedArgs(curriculumScreen, {
                      "sections": sections,
                      "length": length,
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
