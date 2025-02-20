import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class QuizViwer extends StatelessWidget with text_with_button, utils {
  const QuizViwer({super.key});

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
              text(
                  text: "Quiz - 5 Questions",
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
                  onTap: () {
                    Navigation.pushNamed(quizRulesScreen);
                  },
                  borderRadius: 50,
                  title: text(
                    text: "Take Quiz",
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
