import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class MoreItemsList {
  final IconData icon;
  final String label;

  MoreItemsList({required this.icon, required this.label});
}

List<MoreItemsList> moreItems = [
  MoreItemsList(icon: Icons.info, label: "About this Course"),
  MoreItemsList(icon: Icons.share, label: "Share this Course"),
  MoreItemsList(icon: Icons.note, label: "Notes"),
  MoreItemsList(icon: Icons.menu, label: "Resources"),
  MoreItemsList(icon: CupertinoIcons.bell, label: "Announcements"),
  MoreItemsList(icon: CupertinoIcons.star, label: "Add course to favorites"),
  MoreItemsList(icon: Icons.download, label: "Archive this course"),
  MoreItemsList(icon: Icons.bug_report, label: "Report a playback problem"),
];

class MyLearningDetailedScreen extends StatelessWidget
    with text_with_button, utils {
  MyLearningDetailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    PageController pageController = PageController(
      initialPage: 0,
    );

    context.read<ExpansionCubit>().resetIndex();
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: RemoveScrollViewColor(
          child: CustomScrollView(
            scrollBehavior: ScrollBehavior().copyWith(overscroll: true),
            slivers: <Widget>[
              SliverAppBar(
                floating: true,
                pinned: true,
                collapsedHeight: getScreenHeight(context) / 4,
                expandedHeight: getScreenHeight(context) / 4,
                flexibleSpace: VideoPlayer(),
                automaticallyImplyLeading: false,
              ),
              SliverAppBar(
                backgroundColor: theme.canvasColor,
                floating: false,
                pinned: false,
                expandedHeight: 120.0,
                flexibleSpace: Headers(),
                automaticallyImplyLeading: false,
              ),
              SliverAppBar(
                automaticallyImplyLeading: false,
                backgroundColor: theme.canvasColor,
                floating: false,
                pinned: true,
                expandedHeight: 60.0,
                foregroundColor: theme.canvasColor,
                surfaceTintColor: theme.canvasColor,
                flexibleSpace: SliderWidget(pageController: pageController),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: getScreenHeight(context),
                  child: PageView(
                    controller: pageController,
                    onPageChanged: (value) {
                      context.read<SliderCubit>().changeIndicator(value);
                    },
                    children: [Lectures(), MoreList()],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
