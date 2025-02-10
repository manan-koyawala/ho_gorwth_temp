import '../../utilities/package_export.dart';

class Learnings extends StatelessWidget with utils, text_with_button {
  const Learnings({super.key, required this.learnings});
  final List<String> learnings;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(
          text: CustomStrings.header_learnings,
          fontSize: 20,
          textColor: theme.cardColor,
          fontWeight: 7,
        ),
        sizeH10(),
        SizedBox(
          height: 100,
          width: getScreenWidth(context),
          child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: learnings.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.check,
                        color: theme.focusColor,
                        size: 20,
                      ),
                      sizeW10(),
                      Expanded(
                        child: SizedBox(
                          width: getScreenWidth(context),
                          child: text(
                            text: learnings[index],
                            fontSize: 14,
                            textColor: theme.focusColor,
                            overflow: TextOverflow.visible,
                            softWrap: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
