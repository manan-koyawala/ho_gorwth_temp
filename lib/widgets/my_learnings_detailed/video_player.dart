import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class VideoPlayer extends StatelessWidget with text_with_button, utils {
  const VideoPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      children: [
        SizedBox(
          height: getScreenHeight(context) / 4,
          width: getScreenWidth(context),
          // color: Colors.amber,
          child: Image.asset(
            CustomImages.item1,
            fit: BoxFit.cover,
          ),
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
              text(text: "Lecture 5", fontSize: 14, textColor: white),
              sizeH(5),
              text(
                  text: "Refine your course topic using Marketplace Insights",
                  fontSize: 18,
                  textColor: white,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  textAlign: TextAlign.center),
              sizeH(15),
              simpleButton(
                  height: 45,
                  width: getScreenWidth(context) / 3,
                  backgroundColor: theme.hintColor,
                  onTap: () {},
                  borderRadius: 50,
                  title: text(
                    text: CustomStrings.get_started,
                    fontSize: 17,
                    // fontWeight:
                  ))
            ],
          ),
        ),
        iconButton(
            onTap: () {
              Navigation.pop();
            },
            icon: Icon(
              Icons.arrow_back,
              color: white,
            )),
      ],
    );
  }
}
