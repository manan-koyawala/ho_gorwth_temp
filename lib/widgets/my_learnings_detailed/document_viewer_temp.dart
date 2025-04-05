import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class DocumentViewerTemp extends StatelessWidget with text_with_button, utils {
  const DocumentViewerTemp(
      {super.key, this.onTap, required this.url, this.showBack = false});

  final VoidCallback? onTap;
  final String url;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              text(
                  text: "Read your Document",
                  fontSize: 18,
                  textColor: white,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  fontWeight: 7,
                  textAlign: TextAlign.center),
              sizeH(15),
              simpleButton(
                  height: 45,
                  width: getScreenWidth(context) / 3,
                  backgroundColor: theme.hintColor,
                  onTap: onTap ?? () {},
                  borderRadius: 50,
                  title: text(
                    text: "Open",
                    fontSize: 17,
                    // fontWeight:
                  ))
            ],
          ),
        ),
        showBack
            ? iconButton(
                onTap: () {
                  Navigation.pop();
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: white,
                ))
            : Container(),
      ],
    );
  }
}
