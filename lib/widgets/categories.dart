import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class Categories extends StatelessWidget with text_with_button, utils {
  const Categories(
      {super.key, required this.listValue, required this.onIndexChanged});
  final List<String> listValue;
  final ValueChanged<int> onIndexChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
        height: 34,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: listValue.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: ClickEffect(
                onTap: () {
                  onIndexChanged(index);
                },
                borderRadius: radius(50),
                child: Container(
                  height: 34,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: theme.canvasColor,
                      borderRadius: radius(50),
                      border: Border.all(color: theme.hoverColor, width: 1)),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        text(
                          text: listValue[index],
                          fontSize: 16,
                          textColor: theme.hoverColor,
                          fontWeight: 5,
                        )
                      ]),
                ),
              ),
            );
          },
        ));
  }
}
