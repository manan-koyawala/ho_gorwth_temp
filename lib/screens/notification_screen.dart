import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class NotificationScreen extends StatelessWidget with text_with_button, utils {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(
              showBack: true,
              title: "Notifications",
            ),
            Expanded(
                child: ListView.builder(
              padding: const EdgeInsets.all(0),
              itemBuilder: (context, index) {
                return Notificationtem();
              },
            ))
          ],
        ),
      ),
    );
  }
}

class Notificationtem extends StatelessWidget with text_with_button, utils {
  const Notificationtem({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.only(bottom: 10, top: 15),
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(color: CustomColors.borderColor, width: .5))),
      child: CP(
        h: 4,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  text(
                    text: "Tejas",
                    fontSize: 18,
                    textColor: theme.cardColor,
                    maxLines: 2,
                    fontWeight: 7,
                    overflow: TextOverflow.ellipsis,
                  ),
                  text(
                    text: "dsajdskljsdkjf sdkjfldksfjldskjfldskjfkl jds",
                    fontSize: 16,
                    textColor: theme.cardColor,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                text(
                  text: "10/01/2025",
                  fontSize: 14,
                  textColor: theme.focusColor,
                ),
                text(
                  text: "18:42:16 PM",
                  fontSize: 14,
                  textColor: theme.focusColor,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
