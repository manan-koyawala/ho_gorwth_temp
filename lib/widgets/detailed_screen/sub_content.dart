import 'package:flutter/cupertino.dart';
import '../../utilities/package_export.dart';

class SubContent extends StatelessWidget with text_with_button, utils {
  const SubContent({super.key, required this.content});
  final Content content;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        CP(
          h: 25,
          child: text(
            text: content.id.toString(),
            fontSize: 16,
            textAlign: TextAlign.center,
            textColor: theme.cardColor,
          ),
        ),
        Expanded(
          child: CP(
            v: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text(
                          text: content.label,
                          fontSize: 16,
                          textColor: theme.cardColor,
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1),
                      Row(
                        children: [
                          text(
                            text:
                                "${CustomStrings.video} - ${content.length} ${CustomStrings.mins} ",
                            fontSize: 12,
                            textColor: theme.focusColor,
                            softWrap: true,
                          ),
                          Icon(
                            Icons.subtitles,
                            color: theme.focusColor,
                            size: 20,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                sizeW10(),
                Align(
                  alignment: Alignment.centerRight,
                  child: CP(
                      h: 5,
                      child: inkWell(
                        onTap: () {},
                        child: Icon(
                          CupertinoIcons.play_circle,
                          color: CustomColors.primaryColor,
                        ),
                      )),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
