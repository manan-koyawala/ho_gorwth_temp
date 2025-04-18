import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/widgets/app_logo.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class CustomAppBar extends StatelessWidget with text_with_button, utils {
  const CustomAppBar({
    super.key,
    this.showBack,
    this.showNotification,
    this.showAppLogo,
    this.onNotificationTap,
    this.onSignInButtonTap,
    this.showShareIcon,
    this.onShare,
    this.onCartClick,
    this.showCart,
    this.title,
    this.onBack,
    this.fontWeight,
    this.downloadDocument,
    this.showFilter,
    this.onFilterClick,
  });
  final bool? showBack;
  final bool? showNotification;
  final bool? showAppLogo;
  final bool? showShareIcon;
  final bool? showCart;
  final bool? showFilter;
  final String? title;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onSignInButtonTap;
  final VoidCallback? onShare;
  final VoidCallback? onCartClick;
  final VoidCallback? onBack;
  final int? fontWeight;
  final VoidCallback? downloadDocument;
  final VoidCallback? onFilterClick;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      alignment: Alignment.center,
      height: 50,
      width: getScreenWidth(context),
      color: theme.canvasColor,
      child: Row(
        children: [
          showAppLogo == null || showAppLogo == false
              ? Container()
              : AppLogoDark(),
          showBack == null || showBack == false
              ? Container()
              : iconButton(
                  onTap: () {
                    onBack ?? Navigation.pop();
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: theme.cardColor,
                  )),
          Expanded(
            flex: 2,
            child: text(
              text: title ?? '',
              fontSize: 20,
              textColor: theme.cardColor,
              fontWeight: fontWeight ?? 7,
            ),
          ),
          Expanded(
              child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              showNotification == null || showNotification == false
                  ? SizedBox.shrink()
                  : Stack(
                      children: [
                        iconButton(
                            onTap: onNotificationTap ?? () {},
                            icon: Icon(
                              CupertinoIcons.bell,
                              color: theme.cardColor,
                            )),
                        Positioned(
                          right: 15,
                          top: 12,
                          child: CircleAvatar(
                            radius: 5,
                            backgroundColor: CustomColors.primaryColor,
                          ),
                        )
                      ],
                    ),
              showShareIcon == null || showShareIcon == false
                  ? SizedBox.shrink()
                  : Stack(
                      children: [
                        iconButton(
                            onTap: onShare ?? () {},
                            icon: Icon(
                              Icons.share,
                              color: theme.cardColor,
                            )),
                      ],
                    ),
              showCart == null || showCart == false
                  ? SizedBox.shrink()
                  : Stack(
                      children: [
                        iconButton(
                            onTap: onCartClick ?? () {},
                            icon: Icon(
                              CupertinoIcons.cart,
                              color: theme.cardColor,
                            )),
                      ],
                    ),
              showFilter == null || showFilter == false
                  ? SizedBox.shrink()
                  : Stack(
                      children: [
                        iconButton(
                            onTap: onFilterClick ?? () {},
                            icon: Icon(
                              Icons.filter_list,
                              color: theme.cardColor,
                            )),
                      ],
                    ),
              downloadDocument == null
                  ? SizedBox.shrink()
                  : CP(
                      h: 16,
                      child: inkWell(
                          onTap: downloadDocument!,
                          child: Icon(
                            Icons.download,
                            color: theme.cardColor,
                          )),
                    ),
            ],
          ))
        ],
      ),
    );
  }
}
