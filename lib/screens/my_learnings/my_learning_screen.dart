import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class MyLearningsScreen extends StatelessWidget with text_with_button, utils {
  MyLearningsScreen({super.key});

  List<String> categoriesList = [
    CustomStrings.all,
    CustomStrings.live,
    CustomStrings.recorded,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    context.read<ButtonTabCubit>().resetButtonTab();

    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: RemoveScrollViewColor(
            child: CP(
          h: 16,
          v: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(
                title: CustomStrings.my_courses,
                showCart: false,
              ),
              sizeH10(),
              // * button tab
              BlocBuilder<ButtonTabCubit, int>(
                builder: (context, state) {
                  return ButtonTab(
                    listValue: categoriesList,
                    backgroundColor: theme.canvasColor,
                    textColorActive: theme.splashColor,
                    textColorInActive: theme.cardColor,
                    onIndexChanged: (value) {
                      context.read<ButtonTabCubit>().changeButtonTab(value);
                    },
                    inActiveBorderColor: CustomColors.primaryColor,
                    currentIndex: state,
                    fontWeight: 5,
                    textSize: 14,
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    inActiveBackgroundColor: CustomColors.primaryColor,
                  );
                },
              ),
              sizeH(10),
              Expanded(
                  child: ListView(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sizeH(15),
                      text(
                          text: CustomStrings.my_courses,
                          fontSize: 26,
                          fontWeight: 7,
                          textColor: theme.cardColor),
                      sizeH25(),
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return MyLearningProductView(
                              label:
                                  "How to Create an Online Course: The Official Udemy Course",
                              sub_label: "Udemy Instructor Team",
                              image_url: CustomImages.item1,
                              onTap: () {
                                Navigation.pushNamed(myLearningDetailedScreen);
                              },
                              heroTag: 'mycourses$index');
                        },
                      )
                    ],
                  )
                ],
              ))
            ],
          ),
        )),
      ),
    );
  }
}
