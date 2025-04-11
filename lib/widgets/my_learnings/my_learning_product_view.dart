import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class MyLearningProductView extends StatelessWidget
    with text_with_button, utils {
  const MyLearningProductView(
      {super.key,
      required this.label,
      required this.sub_label,
      required this.onTap,
      required this.heroTag,
      required this.image_url,
      required this.onCertificateClick,
      required this.showCertificateButton,
      required this.showProgress,
      required this.progress,
      required this.showEntrolled,
      required this.allowCertificateDownload});
  final String label;
  final String image_url;
  final String sub_label;
  final VoidCallback onTap;
  final VoidCallback onCertificateClick;
  final String heroTag;
  final bool showCertificateButton;
  final bool showProgress;
  final bool showEntrolled;
  final double progress;
  final bool allowCertificateDownload;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: getScreenWidth(context),
      child: ClickEffect(
        onTap: onTap,
        borderRadius: radius(0),
        child: Container(
          margin: const EdgeInsets.only(right: 0, top: 6, bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: heroTag,
                child: ClipRRect(
                  borderRadius: radius(5),
                  child: SizedBox(
                    height: 70,
                    width: 70,
                    child: CachedImageViewer(image_url: image_url),
                  ),
                ),
              ),
              sizeW(15),
              Expanded(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text(
                        maxLines: 2,
                        text: label,
                        fontSize: 16,
                        fontWeight: 5,
                        textColor: theme.cardColor,
                        overflow: TextOverflow.ellipsis,
                      ),
                      sizeH10(),
                      text(
                        maxLines: 2,
                        text: sub_label,
                        fontSize: 12,
                        textColor: theme.focusColor,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (showEntrolled)
                        Column(
                          children: [
                            sizeH10(),
                            text(
                                text: CustomStrings.start_course,
                                fontSize: 16,
                                fontWeight: 7,
                                textColor: theme.hintColor),
                          ],
                        ),
                      if (showProgress)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            sizeH10(),
                            LinearProgressIndicator(
                              backgroundColor:
                                  theme.brightness == Brightness.dark
                                      ? Colors.white24
                                      : Colors.grey.shade200,
                              value: progress / 100.toInt(),
                              minHeight: 4,
                              borderRadius: radius(10),
                              valueColor:
                                  AlwaysStoppedAnimation(theme.hintColor),
                            ),
                            sizeH10(),
                            text(
                              text: "${formatProgress(progress)}% complete",
                              fontSize: 14,
                              textColor: theme.focusColor,
                            ),
                          ],
                        ),
                      if (showCertificateButton)
                        Column(
                          children: [
                            sizeH(10),
                            allowCertificateDownload
                                ? ThemeButton(
                                    h: 40,
                                    w: 140,
                                    onTap: onCertificateClick,
                                    label: CustomStrings.download_certificate,
                                    fontSize: 12,
                                    borderRadius: 5,
                                  )
                                : text(
                                    text: CustomStrings.course_completed,
                                    fontSize: 16,
                                    fontWeight: 7,
                                    textColor: theme.hintColor),
                          ],
                        )
                    ]),
              )
            ],
          ),
        ),
      ),
    );
  }
}
