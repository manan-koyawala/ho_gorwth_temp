import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/widgets/my_learnings/more_items.dart';
import 'package:udemy_x_ho_growth/screens/my_learnings/my_learning_detailed_screen.dart';

class MoreList extends StatelessWidget with text_with_button, utils {
  const MoreList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: NeverScrollableScrollPhysics(),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: moreItems.length,
              itemBuilder: (context, index) {
                return MoreItems(
                    label: moreItems[index].label,
                    onTap: () {},
                    icon: moreItems[index].icon);
              },
            )
          ],
        ),
        sizeH(50),
      ],
    );
  }
}
