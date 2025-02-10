import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class MyRatingBar extends StatelessWidget with text_with_button, utils {
  const MyRatingBar(
      {super.key,
      required this.rating,
      required this.onRatingUpdate,
      this.showRating,
      this.showRatingBack});

  final double rating;
  final bool? showRating;
  final bool? showRatingBack;
  final Function(double) onRatingUpdate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        showRating == null || showRating == false
            ? Container()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  text(
                    text: rating.toString(),
                    fontSize: 12,
                    textColor: theme.cardColor,
                    fontWeight: 5,
                  ),
                  sizeW(5),
                ],
              ),
        RatingBar(
          ignoreGestures: true,
          initialRating: rating,
          direction: Axis.horizontal,
          allowHalfRating: true,
          itemCount: 5,
          itemSize: 10,
          ratingWidget: RatingWidget(
            full: Icon(
              CupertinoIcons.star_fill,
              color: CustomColors.rattingColor,
            ),
            half: Icon(
              CupertinoIcons.star_lefthalf_fill,
              color: CustomColors.rattingColor,
            ),
            empty: Icon(
              CupertinoIcons.star,
              color: CustomColors.rattingColor,
            ),
          ),
          itemPadding: EdgeInsets.symmetric(horizontal: 2),
          onRatingUpdate: onRatingUpdate,
        ),
        showRatingBack == null || showRatingBack == false
            ? Container()
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sizeW(5),
                  text(
                    text: rating.toString(),
                    fontSize: 12,
                    textColor: theme.cardColor,
                    fontWeight: 5,
                  ),
                ],
              ),
      ],
    );
  }
}
