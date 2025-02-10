import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/widgets/product/product_view_h.dart';

class SeeAllCoursesScreen extends StatelessWidget {
  const SeeAllCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: RemoveScrollViewColor(
            child: Column(
          children: [
            CustomAppBar(
              showBack: true,
              showCart: true,
              title: "Recommended for you",
            ),
            Expanded(
              child: CP(
                h: 16,
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    final heroTag = 'seeall1$index';
                    return ProductViewHorizontal(
                        label:
                            "100 Days of Code : The Complete Python Pro Bootcamp",
                        sub_label:
                            "Dr Angela Yu, Developer and Lead Instructor",
                        rating: 4.7,
                        price: 499,
                        image_url: CustomImages.item1,
                        peopleCount: 348483,
                        onTap: () {
                          Navigation.pushNamedArgs(
                              detailedScreen, {"heroTag": heroTag});
                        },
                        bestSeller: true,
                        heroTag: heroTag);
                  },
                ),
              ),
            )
          ],
        )),
      ),
    );
  }
}
