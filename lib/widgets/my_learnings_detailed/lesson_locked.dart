import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class LessonLocked extends StatelessWidget with text_with_button, utils {
  const LessonLocked(
      {super.key, this.onTap, required this.url, this.showBack = false});

  final VoidCallback? onTap;
  final String url;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: getScreenHeight(context) / 4,
          width: getScreenWidth(context),
          child: CachedImageViewer(image_url: url),
        ),
        Container(
          height: getScreenHeight(context) / 4,
          width: getScreenWidth(context),
          decoration: BoxDecoration(
            color: const Color.fromARGB(117, 0, 0, 0),
            borderRadius: radius(5),
          ),
        ),
        Container(
          height: getScreenHeight(context) / 4,
          width: getScreenWidth(context),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.center,
          color: transparent,
          child: text(
              text: "Lesson is Locked",
              fontSize: 20,
              textColor: white,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              fontWeight: 7,
              textAlign: TextAlign.center),
        ),
      ],
    );
  }
}
