import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/controllers/cubit/expansion_cubit.dart';

class CurriculumScreen extends StatelessWidget with text_with_button, utils {
  const CurriculumScreen(
      {super.key, required this.sections, required this.length});
  final List<Section> sections;
  final String length;
  @override
  Widget build(BuildContext context) {
    context.read<ExpansionCubit>().resetIndex();
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(showBack: true),
              sizeH25(),
              CP(
                h: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    text(
                        text: CustomStrings.header_curriculum,
                        fontSize: 20,
                        textColor: theme.cardColor,
                        fontWeight: 7),
                    sizeH10(),
                    text(
                        text: length,
                        fontSize: 14,
                        textColor: theme.focusColor),
                    BlocBuilder<ExpansionCubit, int>(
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
                                          context
                                              .read<ExpansionCubit>()
                                              .changeIndex(index);
                                        } else {
                                          context
                                              .read<ExpansionCubit>()
                                              .resetIndex();
                                        }
                                      },
                                    )))
                                .values
                          ],
                        );
                      },
                    ),
                    sizeH(50),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
