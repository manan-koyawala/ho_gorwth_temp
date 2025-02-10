import 'bottom_navigation_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class BNavigationBar extends StatelessWidget with utils {
  const BNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      alignment: Alignment.center,
      // padding: const EdgeInsets.symmetric(vertical: 13),
      height: 80,
      width: getScreenWidth(context),
      decoration: BoxDecoration(
        color: theme.canvasColor,
        border: Border(
          top: BorderSide(color: theme.hoverColor, width: 1.5),
        ),
      ),
      child: Container(
        // padding: const EdgeInsets.symmetric(horizontal: 10), // old padding
        // padding: const EdgeInsets.symmetric(horizontal: 50),
        color: theme.canvasColor,
        child: BlocBuilder<DashboardCubit, int>(
          builder: (context, state) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BottomNavigationButton(
                  onTap: () => changeDashboard(context, 0),
                  label: CustomStrings.featured,
                  isOpened: state == 0,
                  iconLight: CupertinoIcons.star,
                  iconDark: CupertinoIcons.star_fill,
                ),
                BottomNavigationButton(
                  onTap: () => changeDashboard(context, 1),
                  label: CustomStrings.search,
                  isOpened: state == 1,
                  iconLight: CupertinoIcons.search,
                  iconDark: CupertinoIcons.search,
                ),
                BottomNavigationButton(
                  onTap: () => changeDashboard(context, 2),
                  label: CustomStrings.my_learning,
                  isOpened: state == 2,
                  iconLight: CupertinoIcons.play_circle,
                  iconDark: CupertinoIcons.play_circle_fill,
                ),
                // BottomNavigationButton(
                //   onTap: () => changeDashboard(context, 3),
                //   label: CustomStrings.wish_list,
                //   isOpened: state == 3,
                //   iconLight: CupertinoIcons.heart,
                //   iconDark: CupertinoIcons.heart_fill,
                // ),
                BottomNavigationButton(
                  onTap: () => changeDashboard(context, 3),
                  label: CustomStrings.account,
                  isOpened: state == 3,
                  iconLight: CupertinoIcons.person_circle,
                  iconDark: CupertinoIcons.person_circle_fill,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void changeDashboard(BuildContext context, int val) {
    printDebug(">>>called $val");
    context.read<DashboardCubit>().changeIndicator(val);
  }
}
