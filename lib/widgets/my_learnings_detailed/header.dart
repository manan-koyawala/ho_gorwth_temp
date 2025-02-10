import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class Headers extends StatelessWidget with text_with_button, utils {
  const Headers({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CP(
      h: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sizeH(15),
          text(
            text: "How to Create an Online Course: The Official Udemy Course",
            fontSize: 20,
            maxLines: 2,
            textColor: theme.cardColor,
            overflow: TextOverflow.ellipsis,
          ),
          sizeH(5),
          text(
            text: "Udemy Instructor Team",
            fontSize: 16,
            maxLines: 1,
            textColor: theme.cardColor,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
