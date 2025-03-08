import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/widgets/product/product_view_h.dart';

class SeeAllCoursesScreen extends StatelessWidget {
  const SeeAllCoursesScreen(
      {super.key, required this.courseList, required this.top_label});

  final List<Records> courseList;
  final String top_label;

  onProductViewClick(String course_id, String heroTag) {
    Navigation.pushNamedArgs(
        detailedScreen, {"heroTag": heroTag, "courseId": course_id});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        context.read<ButtonTabCubit>().resetButtonTab();
      },
      child: SafeArea(
        child: Scaffold(
          backgroundColor: theme.canvasColor,
          body: RemoveScrollViewColor(
              child: Column(
            children: [
              CustomAppBar(
                showBack: true,
                showCart: true,
                title: top_label,
              ),
              Expanded(
                child: CP(
                  h: 16,
                  child: ListView.builder(
                    itemCount: courseList.length,
                    itemBuilder: (context, index) {
                      final heroTag = 'seeall1$index';
                      Records course = courseList[index];
                      return ProductViewHorizontal(
                          label: course.name,
                          sub_label: course.amount.toString(),
                          rating: 4.7,
                          price: course.costType.isEmpty ||
                                  course.costType.toLowerCase() ==
                                      CustomStrings.cost_type_free.toLowerCase()
                              ? CustomStrings.cost_type_free
                              : "$rupeeSymbol${course.amount.toStringAsFixed(2)}",
                          image_url: course.images[0].original,
                          peopleCount: 348483,
                          onTap: () {
                            onProductViewClick(course.id, heroTag);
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
      ),
    );
  }
}
