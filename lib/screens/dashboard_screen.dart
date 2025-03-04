import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class DashboardScreen extends StatelessWidget with text_with_button, utils {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    context.read<DashboardCubit>().resetIndicator(0);
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: BlocBuilder<DashboardCubit, int>(
          builder: (context, state) {
            return getPage(state);
          },
        ),
        bottomNavigationBar: BNavigationBar(),
      ),
    );
  }

  Widget getPage(int val) {
    switch (val) {
      case 0:
        return FeaturedScreen();
      case 1:
        return SearchScreen();
      case 2:
        return MyLearningsScreen();
      // case 3:
      //   return WishListScreen();
      case 3:
        return AccountScreen();
      default:
        return FeaturedScreen();
    }
  }
}
