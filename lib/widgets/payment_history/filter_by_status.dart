import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class FilterByState extends StatefulWidget {
  const FilterByState(
      {super.key, required this.onApply, required this.onReset});

  @override
  State<FilterByState> createState() => _FilterByStateState();
  final Function(String val) onApply;
  final VoidCallback onReset;
}

class _FilterByStateState extends State<FilterByState>
    with text_with_button, utils {
  double h = 10;

  String choice = "All";

  void changeChoice(String val) {
    setState(() {
      choice = val;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return inkWell(
      onTap: () {
        showDialog(
          context: context,
          barrierDismissible: true,
          builder: (context) {
            return AlertDialog(
              backgroundColor: theme.canvasColor,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: theme.cardColor,
                ),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              title: SizedBox(
                width: getScreenWidth(context),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        text(
                            text: CustomStrings.filter_by_status,
                            fontSize: 18,
                            textColor: theme.cardColor),
                        iconButton(
                            onTap: () {
                              Navigation.pop();
                            },
                            icon: Icon(
                              Icons.cancel,
                              color: theme.cardColor,
                            ))
                      ],
                    ),
                    Divider(
                      color: theme.cardColor,
                      height: 2,
                    ),
                  ],
                ),
              ),
              content: CP(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StatefulBuilder(
                      builder: (context, setStateDialog) {
                        return Column(
                          children: [
                            FilterRadio(
                                value: CustomStrings.all,
                                currentVal: choice,
                                onTap: (val) {
                                  changeChoice(val);

                                  setStateDialog(() {});
                                }),
                            FilterRadio(
                                value: CustomStrings.successful,
                                currentVal: choice,
                                onTap: (val) {
                                  changeChoice(val);

                                  setStateDialog(() {});
                                }),
                            FilterRadio(
                                value: CustomStrings.pending,
                                currentVal: choice,
                                onTap: (val) {
                                  changeChoice(val);

                                  setStateDialog(() {});
                                }),
                            FilterRadio(
                                value: CustomStrings.failed,
                                currentVal: choice,
                                onTap: (val) {
                                  changeChoice(val);

                                  setStateDialog(() {});
                                }),
                            sizeH25(),
                            Row(
                              children: [
                                Expanded(
                                  child: simpleButton(
                                      borderRadius: 5,
                                      height: 50,
                                      backgroundColor: theme.hintColor,
                                      onTap: () {
                                        changeChoice(CustomStrings.all);
                                        setStateDialog(() {});
                                        widget.onReset();
                                      },
                                      title: text(
                                          text: CustomStrings.reset,
                                          fontSize: 18,
                                          fontWeight: 5,
                                          textColor: CustomColors.appBlack)),
                                ),
                                sizeW10(),
                                Expanded(
                                  child: simpleButton(
                                      borderRadius: 5,
                                      height: 50,
                                      backgroundColor: theme.hintColor,
                                      onTap: () => widget.onApply(choice),
                                      title: text(
                                          text: CustomStrings.apply,
                                          fontSize: 18,
                                          fontWeight: 5,
                                          textColor: CustomColors.appBlack)),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        height: 50,
        decoration: BoxDecoration(
            color: theme.canvasColor,
            borderRadius: radius(5),
            border: Border.all(color: theme.hoverColor)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            text(
                text: choice == CustomStrings.all
                    ? CustomStrings.filter_by_status
                    : choice,
                fontSize: 14,
                textColor: theme.cardColor),
            Icon(
              Icons.filter_list,
              color: theme.cardColor,
            )
          ],
        ),
      ),
    );
  }
}
