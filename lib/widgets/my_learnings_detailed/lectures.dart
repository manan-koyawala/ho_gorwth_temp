import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class Lectures extends StatelessWidget with text_with_button, utils {
  const Lectures({super.key});

  @override
  Widget build(BuildContext context) {
    return CP(
      h: 16,
      child: BlocBuilder<ExpansionCubit, int>(
        builder: (context, state) {
          return ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              ...sections
                  .asMap()
                  .map((index, section) => MapEntry(
                      index,
                      ExpansionTileWidget(
                        key: Key("builder $state"),
                        section: section,
                        initiallyExpanded: index == state,
                        onExpansionChanged: (newState) {
                          if (newState) {
                            context.read<ExpansionCubit>().changeIndex(index);
                          } else {
                            context.read<ExpansionCubit>().resetIndex();
                          }
                        },
                      )))
                  .values
            ],
          );
        },
      ),
    );
  }
}
