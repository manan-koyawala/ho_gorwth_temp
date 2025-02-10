import 'package:udemy_x_ho_growth/models/payment_history.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class PaymentHistoryCard extends StatelessWidget with text_with_button, utils {
  const PaymentHistoryCard({
    super.key,
    required this.course_name,
    required this.order_id,
    required this.date,
    required this.price,
    required this.onDownload,
    required this.status,
  });

  final String course_name;
  final String order_id;
  final String date;
  final double price;
  final PaymentStatus status;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    getStatusColor(PaymentStatus s) {
      switch (s) {
        case PaymentStatus.success:
          return Colors.green;
        case PaymentStatus.failed:
          return Colors.red;
        case PaymentStatus.pending:
          return Colors.blue;
      }
    }

    getStatusIcon(PaymentStatus s) {
      switch (s) {
        case PaymentStatus.success:
          return Icons.check_circle;
        case PaymentStatus.failed:
          return Icons.warning_rounded;
        case PaymentStatus.pending:
          return Icons.hourglass_empty;
      }
    }

    getStatus(PaymentStatus s) {
      switch (s) {
        case PaymentStatus.success:
          return CustomStrings.success;
        case PaymentStatus.failed:
          return CustomStrings.failed;
        case PaymentStatus.pending:
          return CustomStrings.pending;
      }
    }

    return Container(
      width: getScreenWidth(context),
      padding: const EdgeInsets.only(bottom: 10, top: 20),
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: CustomColors.borderColor, width: .5),
        ),
      ),
      child: CP(
        h: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Course name & status
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: text(
                    text: course_name,
                    fontSize: 18,
                    maxLines: 2,
                    textColor: theme.cardColor,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                sizeW10(),
                Container(
                    alignment: Alignment.center,
                    height: 32,
                    width: 100,
                    decoration: BoxDecoration(
                        color: theme.canvasColor,
                        borderRadius: radius(5),
                        border: Border.all(
                            color: getStatusColor(status), width: 1.5)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          getStatusIcon(status),
                          color: getStatusColor(status),
                          size: 14,
                        ),
                        sizeW(7),
                        text(
                          text: getStatus(status),
                          fontSize: 12,
                          fontWeight: 7,
                          textColor: getStatusColor(status),
                        ),
                      ],
                    ))
              ],
            ),
            sizeH10(),

            // Order id
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                text(
                    text: "${CustomStrings.order_id} : ",
                    fontSize: 16,
                    textColor: theme.cardColor),
                sizeW(5),
                text(text: order_id, fontSize: 14, textColor: theme.cardColor)
              ],
            ),
            sizeH10(),

            // Date
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                text(
                    text: "${CustomStrings.date} : ",
                    fontSize: 16,
                    textColor: theme.cardColor),
                sizeW(5),
                text(text: date, fontSize: 14, textColor: theme.cardColor)
              ],
            ),
            sizeH10(),
            // Price & Invoice download button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: text(
                      text:
                          "${CustomStrings.rupee_symbol}${price.toStringAsFixed(0)} /-",
                      fontSize: 20,
                      textColor: theme.cardColor,
                      fontWeight: 7),
                ),
                ThemeButton(
                  h: 40,
                  w: 110,
                  fontSize: 16,
                  onTap: () {},
                  borderRadius: 5,
                  label: CustomStrings.download,
                ),
              ],
            ),
            sizeH10(),
          ],
        ),
      ),
    );
  }
}
