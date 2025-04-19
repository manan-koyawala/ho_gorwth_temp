import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class ProductView extends StatelessWidget with text_with_button, utils {
  const ProductView(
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
      this.costType,
      this.courseLevel});
  final bool? bestSeller;
  final String label;
  final String sub_label;
  final double rating;
  final double price;
  final String image_url;
  final int peopleCount;
  final VoidCallback onTap;
  final String heroTag;
  final String? costType;
  final String? courseLevel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    printDebug(">> course level ${courseLevel}");
    return SizedBox(
      height: 300,
      width: getScreenWidth(context) * .6,
      child: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: ClickEffect(
          onTap: onTap,
          borderRadius: radius(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: heroTag,
                child: ClipRRect(
                  borderRadius: radius(10),
                  child: SizedBox(
                      height: 140,
                      width: getScreenWidth(context) * .6,
                      child: CachedImageViewer(image_url: image_url)),
                ),
              ),
              sizeH(5),
              text(
                text: label,
                fontSize: 20,
                fontWeight: 5,
                softWrap: true,
                maxLines: 2,
                textColor: theme.cardColor,
              ),
              sizeH(5),
              text(
                text: sub_label,
                fontSize: 12,
                maxLines: 1,
                textColor: theme.focusColor,
              ),
              sizeH(5),
              Row(
                children: [
                  MyRatingBar(rating: rating, onRatingUpdate: (rating) {}),
                  sizeW(5),
                  text(
                    text: "($peopleCount)",
                    fontSize: 10,
                    textColor: theme.focusColor,
                  ),
                ],
              ),
              sizeH(5),
              text(
                text: costType == null ||
                        costType!.isEmpty ||
                        costType!.toLowerCase() ==
                            CustomStrings.cost_type_free.toLowerCase()
                    ? CustomStrings.cost_type_free
                    : "$rupeeSymbol${price.toStringAsFixed(2)}",
                fontSize: 18,
                fontWeight: 7,
                textColor: theme.cardColor,
              ),
              sizeH10(),
              courseLevel != null && courseLevel != ""
                  ? Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                          color: theme.canvasColor,
                          border: Border.all(color: theme.hoverColor),
                          borderRadius: radius(20)),
                      child: text(
                          text: courseLevel!,
                          fontSize: 14,
                          textColor: theme.hoverColor),
                    )
                  : Container()
              // bestSeller != null && bestSeller!
              //     ? Container(
              //         padding: const EdgeInsets.all(6),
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
              //     : Container()
            ],
          ),
        ),
      ),
    );
  }
}
