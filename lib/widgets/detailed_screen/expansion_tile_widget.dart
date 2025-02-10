import 'sub_content.dart';
import '../../utilities/package_export.dart';
import 'package:expansion_widget/expansion_widget.dart';

class ExpansionTileWidget extends StatelessWidget with text_with_button, utils {
  const ExpansionTileWidget(
      {super.key,
      required this.section,
      this.initiallyExpanded,
      this.onExpansionChanged});

  final Section section;
  final bool? initiallyExpanded;
  final Function(bool)? onExpansionChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ExpansionWidget(
        key: key,
        onExpansionChanged: onExpansionChanged,
        initiallyExpanded: initiallyExpanded ?? false,
        titleBuilder:
            (double animationValue, _, bool isExpaned, toogleFunction) {
          return inkWell(
              onTap: () => toogleFunction(animated: true),
              child: Padding(
                padding: EdgeInsets.only(right: 8, bottom: 15, top: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: text(
                      text: "Section ${section.id} - ${section.title}",
                      fontSize: 16,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textColor: theme.focusColor,
                    )),
                    sizeW10(),
                    Center(
                        child: Icon(
                      isExpaned ? Icons.remove : Icons.add,
                      size: 20,
                      color: CustomColors.primaryColor,
                    ))
                  ],
                ),
              ));
        },
        content: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                      child: Column(
                    children: [
                      ...section.content
                          .map((element) => SubContent(content: element))
                    ],
                  )),
                ],
              )
            ],
          ),
        ));
  }
}
