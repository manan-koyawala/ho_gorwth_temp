import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    setUpDashboard();
    super.initState();
  }

  // It will only show the My Learnings screen whenever the condition to show the My Learnings screen is true
  setUpDashboard() {
    bool mbool = CommonSharedPreferences.getShowMyLearning();
    printDebug(">>> BOOL $mbool");
    if (mbool) {
      context.read<DashboardCubit>().changeIndicator(2);
    } else {
      context.read<DashboardCubit>().changeIndicator(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
