import 'package:udemy_x_ho_growth/models/payment_history.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class PaymentHistoryScreen extends StatefulWidget
    with text_with_button, utils, formField {
  PaymentHistoryScreen({super.key});

  @override
  State<PaymentHistoryScreen> createState() => _PaymentHistoryScreenState();
}

class _PaymentHistoryScreenState extends State<PaymentHistoryScreen>
    with text_with_button, utils {
  List<PaymentHistory> filterHistoryList = [
    PaymentHistory(
      course_name: "Course 1",
      order_id: "order_001",
      date: "2025-02-04", // Today
      price: 100,
      payment_status: PaymentStatus.failed,
    ),
    PaymentHistory(
      course_name: "Course 2",
      order_id: "order_002",
      date: "2025-02-01", // This month
      price: 200,
      payment_status: PaymentStatus.pending,
    ),

    // History from last month
    PaymentHistory(
      course_name: "Course 3",
      order_id: "order_003",
      date: "2025-01-28", // Last month
      price: 150,
      payment_status: PaymentStatus.success,
    ),
    PaymentHistory(
      course_name: "Course 4",
      order_id: "order_004",
      date: "2025-01-04", // Last month
      price: 100,
      payment_status: PaymentStatus.pending,
    ),

    // History from previous months and years
    PaymentHistory(
      course_name: "Course 5",
      order_id: "order_005",
      date: "2024-12-20", // Last year
      price: 130,
      payment_status: PaymentStatus.failed,
    ),
    PaymentHistory(
      course_name: "Course 6",
      order_id: "order_006",
      date: "2024-11-30", // Last year
      price: 180,
      payment_status: PaymentStatus.success,
    ),

    // Older history (Past few months)
    PaymentHistory(
      course_name: "Course 7",
      order_id: "order_007",
      date: "2024-09-15", // Older history
      price: 200,
      payment_status: PaymentStatus.pending,
    ),
    PaymentHistory(
      course_name: "Course 8",
      order_id: "order_008",
      date: "2024-06-01", // Even older
      price: 120,
      payment_status: PaymentStatus.success,
    ),

    // Some edge cases like Future Date (for testing)
    PaymentHistory(
      course_name: "Course 9",
      order_id: "order_009",
      date: "2025-03-15", // Future date
      price: 100,
      payment_status: PaymentStatus.failed,
    ),
    PaymentHistory(
      course_name: "Course 10",
      order_id: "order_001",
      date: "2025-02-05", // Today
      price: 100,
      payment_status: PaymentStatus.failed,
    ),
  ];
  List<PaymentHistory> originalHistoryList = [
    PaymentHistory(
      course_name: "Course 1",
      order_id: "order_001",
      date: "2025-02-04", // Today
      price: 100,
      payment_status: PaymentStatus.failed,
    ),
    PaymentHistory(
      course_name: "Course 2",
      order_id: "order_002",
      date: "2025-02-01", // This month
      price: 200,
      payment_status: PaymentStatus.pending,
    ),

    // History from last month
    PaymentHistory(
      course_name: "Course 3",
      order_id: "order_003",
      date: "2025-01-28", // Last month
      price: 150,
      payment_status: PaymentStatus.success,
    ),
    PaymentHistory(
      course_name: "Course 4",
      order_id: "order_004",
      date: "2025-01-04", // Last month
      price: 100,
      payment_status: PaymentStatus.pending,
    ),

    // History from previous months and years
    PaymentHistory(
      course_name: "Course 5",
      order_id: "order_005",
      date: "2024-12-20", // Last year
      price: 130,
      payment_status: PaymentStatus.failed,
    ),
    PaymentHistory(
      course_name: "Course 6",
      order_id: "order_006",
      date: "2024-11-30", // Last year
      price: 180,
      payment_status: PaymentStatus.success,
    ),

    // Older history (Past few months)
    PaymentHistory(
      course_name: "Course 7",
      order_id: "order_007",
      date: "2024-09-15", // Older history
      price: 200,
      payment_status: PaymentStatus.pending,
    ),
    PaymentHistory(
      course_name: "Course 8",
      order_id: "order_008",
      date: "2024-06-01", // Even older
      price: 120,
      payment_status: PaymentStatus.success,
    ),

    // Some edge cases like Future Date (for testing)
    PaymentHistory(
      course_name: "Course 9",
      order_id: "order_009",
      date: "2025-03-15", // Future date
      price: 100,
      payment_status: PaymentStatus.failed,
    ),
    PaymentHistory(
      course_name: "Course 10",
      order_id: "order_001",
      date: "2025-02-05", // Today
      price: 100,
      payment_status: PaymentStatus.failed,
    ),
  ];
  String date = CustomStrings.all;
  String status = CustomStrings.all;
  DateTime? startDate, endDate;

  PaymentStatus pStatus = PaymentStatus.success;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: Column(
          children: [
            CustomAppBar(
              showBack: true,
              title: CustomStrings.payment_history,
            ),
            sizeH(15),
            CP(
              h: 16,
              child: Row(
                children: [
                  Expanded(
                      child: FilterByDate(
                    onApply: (val, start, end) =>
                        onFilterByDate(val, start, end),
                    onReset: onResetByDate,
                  )),
                  sizeW(20),
                  Expanded(
                      child: FilterByState(
                    onApply: (val) => onFilterByStatus(val),
                    onReset: onResetByStatus,
                  )),
                ],
              ),
            ),
            sizeH25(),
            Expanded(
                child: filterHistoryList.isEmpty
                    ? Center(
                        child: text(
                            text: CustomStrings.no_purchases_here,
                            fontSize: 20,
                            fontWeight: 7,
                            textColor: theme.hoverColor),
                      )
                    : ListView.builder(
                        itemCount: filterHistoryList.length,
                        itemBuilder: (context, index) {
                          final history = filterHistoryList[index];
                          return PaymentHistoryCard(
                              status: history.payment_status,
                              course_name: history.course_name,
                              order_id: history.order_id,
                              date: history.date,
                              price: history.price,
                              onDownload: () {});
                        },
                      )),
            sizeH25(),
          ],
        ),
      ),
    );
  }

  onResetByDate() {
    setState(() {
      date = CustomStrings.all;
    });
    filterData();
  }

  onResetByStatus() {
    setState(() {
      status = CustomStrings.all;
    });
    filterData();
  }

  onFilterByDate(String val, DateTime? s, DateTime? e) {
    if (val == CustomStrings.all) {
      setState(() {
        date = val;
      });
    } else if (val == CustomStrings.today) {
      setState(() {
        date = val;
      });
    } else if (val == CustomStrings.last_7_days) {
      setState(() {
        date = val;
      });
    } else if (val == CustomStrings.last_30_days) {
      setState(() {
        date = val;
      });
    } else if (val == CustomStrings.this_month) {
      setState(() {
        date = val;
      });
    } else if (val == CustomStrings.last_month) {
      setState(() {
        date = val;
      });
    } else if (val == CustomStrings.custom_range) {
      setState(() {
        date = val;
        startDate = s;
        endDate = e;
      });
    }

    filterData();
  }

  // * Done
  onFilterByStatus(String val) {
    printDebug(">>> $date $status");

    if (val == CustomStrings.all) {
      setState(() {
        status = val;
      });
    } else if (val == CustomStrings.successful) {
      setState(() {
        status = val;
        pStatus = PaymentStatus.success;
      });
    } else if (val == CustomStrings.pending) {
      setState(() {
        status = val;
        pStatus = PaymentStatus.pending;
      });
    } else if (val == CustomStrings.failed) {
      setState(() {
        status = val;
        pStatus = PaymentStatus.failed;
      });
    }

    filterData();
  }

  filterData() {
    printDebug(">>> $date $status");

    DateTime today = DateTime.now();
    DateTime last7Days = today.subtract(Duration(days: 7));
    DateTime last30Days = today.subtract(Duration(days: 30));
    DateTime firstDayOfThisMonth = DateTime(today.year, today.month, 1);
    DateTime firstDayOfLastMonth = DateTime(today.year, today.month - 1, 1);
    DateTime lastDayOfLastMonth = DateTime(today.year, today.month, 0);

    if (date == CustomStrings.all && status == CustomStrings.all) {
      setState(() {
        filterHistoryList = originalHistoryList;
      });
    } else if (date == CustomStrings.all && status != CustomStrings.all) {
      setState(() {
        filterHistoryList = originalHistoryList
            .where((e) => e.payment_status == pStatus)
            .toList();
      });
    } else if (date != CustomStrings.all && status == CustomStrings.all) {
      setState(() {
        if (date == CustomStrings.today) {
          filterHistoryList = originalHistoryList
              .where((e) =>
                  DateTime.parse(e.date).day == today.day &&
                  DateTime.parse(e.date).month == today.month &&
                  DateTime.parse(e.date).year == today.year)
              .toList();
        } else if (date == CustomStrings.last_7_days) {
          filterHistoryList = originalHistoryList
              .where((e) => DateTime.parse(e.date).isAfter(last7Days))
              .toList();
        } else if (date == CustomStrings.last_30_days) {
          filterHistoryList = originalHistoryList
              .where((e) => DateTime.parse(e.date).isAfter(last30Days))
              .toList();
        } else if (date == CustomStrings.this_month) {
          filterHistoryList = originalHistoryList
              .where((e) =>
                  DateTime.parse(e.date).isAfter(
                      firstDayOfThisMonth.subtract(Duration(days: 1))) &&
                  DateTime.parse(e.date).isBefore(today.add(Duration(days: 1))))
              .toList();
        } else if (date == CustomStrings.last_month) {
          filterHistoryList = originalHistoryList
              .where((e) =>
                  DateTime.parse(e.date).isAfter(
                      firstDayOfLastMonth.subtract(Duration(days: 1))) &&
                  DateTime.parse(e.date)
                      .isBefore(lastDayOfLastMonth.add(Duration(days: 1))))
              .toList();
        } else if (date == CustomStrings.custom_range) {
          if (startDate != null && endDate != null) {
            printDebug(">>> ${startDate.toString()} ${endDate.toString()}");
            setState(() {
              filterHistoryList = originalHistoryList.where((e) {
                DateTime paymentDate = DateTime.parse(e.date);

                return paymentDate.isAfter(startDate!) &&
                    paymentDate.isBefore(endDate!);
              }).toList();
            });
          }
        }
      });
    } else if (date != CustomStrings.all && status != CustomStrings.all) {
      setState(() {
        if (date == CustomStrings.today) {
          filterHistoryList = originalHistoryList
              .where((e) =>
                  DateTime.parse(e.date).day == today.day &&
                  DateTime.parse(e.date).month == today.month &&
                  DateTime.parse(e.date).year == today.year &&
                  e.payment_status == pStatus)
              .toList();
        } else if (date == CustomStrings.last_7_days) {
          filterHistoryList = originalHistoryList
              .where((e) =>
                  DateTime.parse(e.date).isAfter(last7Days) &&
                  e.payment_status == pStatus)
              .toList();
        } else if (date == CustomStrings.last_30_days) {
          filterHistoryList = originalHistoryList
              .where((e) =>
                  DateTime.parse(e.date).isAfter(last30Days) &&
                  e.payment_status == pStatus)
              .toList();
        } else if (date == CustomStrings.this_month) {
          filterHistoryList = originalHistoryList
              .where((e) =>
                  DateTime.parse(e.date).isAfter(
                      firstDayOfThisMonth.subtract(Duration(days: 1))) &&
                  DateTime.parse(e.date)
                      .isBefore(today.add(Duration(days: 1))) &&
                  e.payment_status == pStatus)
              .toList();
        } else if (date == CustomStrings.last_month) {
          filterHistoryList = originalHistoryList
              .where((e) =>
                  DateTime.parse(e.date).isAfter(
                      firstDayOfLastMonth.subtract(Duration(days: 1))) &&
                  DateTime.parse(e.date)
                      .isBefore(lastDayOfLastMonth.add(Duration(days: 1))) &&
                  e.payment_status == pStatus)
              .toList();
        } else if (date == CustomStrings.custom_range) {
          if (startDate != null && endDate != null) {
            printDebug(">>> ${startDate.toString()} ${endDate.toString()}");
            setState(() {
              filterHistoryList = originalHistoryList.where((e) {
                DateTime paymentDate = DateTime.parse(e.date);

                return paymentDate.isAfter(startDate!) &&
                    paymentDate.isBefore(endDate!) &&
                    e.payment_status == pStatus;
              }).toList();
            });
          }
        }
      });
    }

    Navigation.pop();
  }
}
