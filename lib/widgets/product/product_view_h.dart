import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class ProductViewHorizontal extends StatelessWidget
    with text_with_button, utils {
  const ProductViewHorizontal(
      {super.key,
      this.bestSeller,
      required this.label,
      required this.sub_label,
      required this.rating,
      required this.price,
      required this.image_url,
      required this.peopleCount,
      required this.onTap,
      required this.heroTag,
      required this.courseLevel});
  final bool? bestSeller;
  final String label;
  final String sub_label;
  final double rating;
  final String price;
  final String image_url;
  final int peopleCount;
  final VoidCallback onTap;
  final String heroTag;
  final String? courseLevel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: getScreenWidth(context),
      child: ClickEffect(
        onTap: onTap,
        borderRadius: radius(0),
        child: Container(
          margin: const EdgeInsets.only(right: 0, top: 6),
          decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: theme.shadowColor))),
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
                    sizeH10(),
                    Row(
                      children: [
                        MyRatingBar(
                            rating: rating, onRatingUpdate: (rating) {}),
                        sizeW(5),
                        text(
                          text: "($peopleCount)",
                          fontSize: 10,
                          textColor: theme.focusColor,
                        ),
                      ],
                    ),
                    sizeH10(),
                    text(
                      text: price,
                      fontSize: 18,
                      fontWeight: 7,
                      textColor: theme.cardColor,
                    ),
                    sizeH10(),
                    courseLevel != null && courseLevel != ""
                        ? Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                                color: theme.canvasColor,
                                border: Border.all(color: theme.hoverColor),
                                borderRadius: radius(20)),
                            child: text(
                                text: courseLevel!,
                                fontSize: 14,
                                textColor: theme.hoverColor),
                          )
                        : Container(),
                    // bestSeller != null && bestSeller!
                    //     ? Container(
                    //         padding: const EdgeInsets.all(6),
                    //         margin: const EdgeInsets.only(top: 10),
                    //         decoration: BoxDecoration(
                    //           color: CustomColors.primaryColor,
                    //           borderRadius: radius(2),
                    //         ),
                    //         child: text(
                    //           text: "Bestseller",
                    //           fontSize: 12,
                    //           fontWeight: 5,
                    //           textColor: black, // black
                    //         ),
                    //       )
                    //     : Container(),
                    sizeH10(),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
