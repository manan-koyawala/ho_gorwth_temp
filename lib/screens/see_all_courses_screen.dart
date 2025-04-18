import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/widgets/product/product_view_h.dart';

class SeeAllCoursesScreen extends StatefulWidget {
  const SeeAllCoursesScreen(
      {super.key, required this.courseList, required this.top_label});

  final List<Records> courseList;
  final String top_label;

  @override
  State<SeeAllCoursesScreen> createState() => _SeeAllCoursesScreenState();
}

class _SeeAllCoursesScreenState extends State<SeeAllCoursesScreen> {
  onProductViewClick(String course_id, String heroTag) {
    Navigation.pushNamedArgs(
        detailedScreen, {"heroTag": heroTag, "courseId": course_id});
  }

  List<Records> liveCoursesFilterList = [];
  bool isLiveCourses = false;
  @override
  void initState() {
    liveCoursesFilterList = widget.courseList;
    isLiveCourses = widget.top_label == CustomStrings.live_courses;
    super.initState();
  }

  filterList(String courseType) {
    if (courseType == "all") {
      setState(() {
        liveCoursesFilterList = widget.courseList;
      });
      return;
    }

    setState(() {
      liveCoursesFilterList = widget.courseList.where(
        (e) {
          return e.courseMode?.name.toLowerCase() == courseType;
        },
      ).toList();
    });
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
                showFilter: isLiveCourses,
                onFilterClick: () {
                  showMenu<String>(
                    context: context,
                    position: RelativeRect.fromLTRB(100, 100, 0, 0),
                    items: [
                      PopupMenuItem<String>(value: 'all', child: Text('All')),
                      PopupMenuItem<String>(
                          value: 'offline', child: Text('Offline')),
                      PopupMenuItem<String>(
                          value: 'online', child: Text('Online')),
                    ],
                  ).then((value) {
                    if (value != null) {
                      switch (value) {
                        case "all":
                          filterList("all");
                          break;
                        case "offline":
                          filterList("offline");
                          break;
                        case "online":
                          filterList("online");
                          break;
                        default:
                          filterList("all");
                      }
                    }
                  });
                },
                title: widget.top_label,
              ),
              Expanded(
                child: CP(
                  h: 16,
                  child: ListView.builder(
                    itemCount: isLiveCourses
                        ? liveCoursesFilterList.length
                        : widget.courseList.length,
                    itemBuilder: (context, index) {
                      final heroTag = 'seeall1$index';
                      Records course = isLiveCourses
                          ? liveCoursesFilterList[index]
                          : widget.courseList[index];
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
