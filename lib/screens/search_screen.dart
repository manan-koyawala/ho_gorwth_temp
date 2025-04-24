import '../widgets/search_bar.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class SearchScreen extends StatelessWidget with text_with_button, utils {
  SearchScreen({super.key});

  List<String> categories = [
    "Development",
    "Business",
    "Design",
    "IT & Software",
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        context.read<DashboardCubit>().changeIndicator(0);
      },
      child: SafeArea(
        child: Scaffold(
          backgroundColor: theme.canvasColor,
          body: RemoveScrollViewColor(
              child: CP(
            h: 16,
            v: 16,
            child: Column(
              children: [
                CustomSearchBar(
                  showCart: false,
                ),
                sizeH25(),
                Expanded(
                  child: ListView(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          text(
                              text: "Browse categories",
                              fontSize: 18,
                              fontWeight: 7,
                              textColor: theme.cardColor),
                          sizeH(10),
                          ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: categories.length,
                            itemBuilder: (context, index) {
                              return CP(
                                v: 5,
                                child: ClickEffect(
                                  borderRadius: radius(0),
                                  onTap: () {},
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      text(
                                          text: categories[index],
                                          fontSize: 16,
                                          textColor: theme.cardColor,
                                          fontWeight: 5),
                                      iconButton(
                                          onTap: () {},
                                          icon: Icon(
                                            Icons.arrow_right_alt,
                                            color: theme.cardColor,
                                          ))
                                    ],
                                  ),
                                ),
                              );
                            },
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ),
      ),
    );
  }
}
