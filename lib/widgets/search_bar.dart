import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class CustomSearchBar extends StatelessWidget
    with text_with_button, utils, formField {
  const CustomSearchBar({
    super.key,
    this.onCartClick,
    this.showCart,
  });

  final bool? showCart;
  final VoidCallback? onCartClick;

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
          Expanded(
              child: textFormField(
            prefixIcon: Icon(
              Icons.search,
              color: theme.cardColor,
            ),
            hintText: "Search",
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
            borderRadius: 5,
            context: context,
            fieldColor: theme.brightness == Brightness.dark
                ? CustomColors.blackShadow
                : theme.primaryColor,
            backgroundColor: theme.brightness == Brightness.dark
                ? CustomColors.blackShadow
                : white,
            funValidate: (val) => Validator.fieldRequired(val),
            hintStyle: TextStyle(
              color: theme.cardColor,
              fontSize: 16,
            ),
            isborder: theme.brightness == Brightness.dark ? false : true,
            initialValue: '',
          )),
          showCart == null || showCart == false
              ? Container()
              : iconButton(
                  onTap: onCartClick ?? () {},
                  icon: Icon(
                    CupertinoIcons.cart,
                    color: theme.cardColor,
                  )),
        ],
      ),
    );
  }
}
