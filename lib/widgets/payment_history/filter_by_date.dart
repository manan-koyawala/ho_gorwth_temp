import 'package:intl/intl.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class FilterByDate extends StatefulWidget {
  const FilterByDate({super.key, required this.onApply, required this.onReset});
  final Function(String val, DateTime? startDate, DateTime? endDate) onApply;
  final VoidCallback onReset;

  @override
  State<FilterByDate> createState() => _FilterByDateState();
}

class _FilterByDateState extends State<FilterByDate>
    with text_with_button, utils, formField {
  double h = 10;

  String choice = CustomStrings.all;
  DateTime? start, end;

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
                            text: CustomStrings.filter_by_date,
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
                                value: CustomStrings.today,
                                currentVal: choice,
                                onTap: (val) {
                                  changeChoice(val);

                                  setStateDialog(() {});
                                }),
                            FilterRadio(
                                value: CustomStrings.last_7_days,
                                currentVal: choice,
                                onTap: (val) {
                                  changeChoice(val);

                                  setStateDialog(() {});
                                }),
                            FilterRadio(
                                value: CustomStrings.last_30_days,
                                currentVal: choice,
                                onTap: (val) {
                                  changeChoice(val);

                                  setStateDialog(() {});
                                }),
                            FilterRadio(
                                value: CustomStrings.this_month,
                                currentVal: choice,
                                onTap: (val) {
                                  changeChoice(val);

                                  setStateDialog(() {});
                                }),
                            FilterRadio(
                                value: CustomStrings.last_month,
                                currentVal: choice,
                                onTap: (val) {
                                  changeChoice(val);

                                  setStateDialog(() {});
                                }),
                            FilterRadio(
                                value: CustomStrings.custom_range,
                                currentVal: choice,
                                onTap: (val) async {
                                  changeChoice(val);
                                  setStateDialog(() {});
                                }),
                            sizeH10(),
                            choice == CustomStrings.custom_range
                                ? inkWell(
                                    onTap: () async {
                                      DateTimeRange? range =
                                          await showCustomRangePicker();
                                      setState(() {
                                        start = range?.start;
                                        end = range?.end;
                                      });
                                      setStateDialog(() {});
                                    },
                                    child: Container(
                                      alignment: Alignment.centerLeft,
                                      height: 50,
                                      padding: const EdgeInsets.only(left: 16),
                                      width: getScreenWidth(context),
                                      decoration: BoxDecoration(
                                        color: theme.canvasColor,
                                        border:
                                            Border.all(color: theme.hoverColor),
                                        borderRadius: radius(10),
                                      ),
                                      child: text(
                                          text: start != null && end != null
                                              ? "${DateFormat('yyyy-MM-dd').format(start!)} to ${DateFormat('yyyy-MM-dd').format(end!)}"
                                              : "yyyy mm dd",
                                          fontSize: 18,
                                          textColor: theme.cardColor),
                                    ),
                                  )
                                : Container(),
                            sizeH25(),
                            Row(
                              children: [
                                Expanded(
                                  child: simpleButton(
                                      backgroundColor: theme.hintColor,
                                      borderRadius: 5,
                                      height: 50,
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
                                      backgroundColor: theme.hintColor,
                                      borderRadius: 5,
                                      height: 50,
                                      onTap: () => {
                                            if (choice ==
                                                    CustomStrings
                                                        .custom_range &&
                                                start == null &&
                                                end == null)
                                              {
                                                toast(
                                                    "Please select date range")
                                              }
                                            else
                                              {
                                                widget.onApply(
                                                    choice, start, end)
                                              }
                                          },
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
                    ? CustomStrings.filter_by_date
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

  Future<DateTimeRange?> showCustomRangePicker() async {
    return showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
  }
}
