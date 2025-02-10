import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class MyProfileScreen extends StatelessWidget
    with text_with_button, utils, formField {
  MyProfileScreen({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double height = getScreenHeight(context) / 7;

    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: Column(
          children: [
            CustomAppBar(
              showBack: true,
              title: "My Profile",
            ),
            sizeH25(),
            Expanded(
              child: SingleChildScrollView(
                child: CP(
                  h: 16,
                  child: Column(
                    children: [
                      AccountImage(
                        height: height,
                        showEditIcon: true,
                        onTap: () {},
                      ),
                      Form(
                          key: formKey,
                          child: Column(
                            children: [
                              sizeH25(),
                              TextFieldTitle(
                                label: CustomStrings.full_name,
                              ),
                              textFormField(
                                context: context,
                                hintText: CustomStrings.full_name,
                                funValidate: (val) =>
                                    Validator.fieldRequired(val),
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                              ),
                              sizeH25(),
                              TextFieldTitle(
                                label: CustomStrings.gender,
                              ),
                              textFormField(
                                readOnly: true,
                                context: context,
                                hintText: CustomStrings.gender,
                                funValidate: (val) =>
                                    Validator.fieldRequired(val),
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                                suffixIcon: DropDownIcon(onTap: () {}),
                              ),
                              sizeH25(),
                              TextFieldTitle(
                                label: CustomStrings.birth_date,
                              ),
                              textFormField(
                                readOnly: true,
                                context: context,
                                hintText: CustomStrings.birth_date,
                                funValidate: (val) =>
                                    Validator.fieldRequired(val),
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                                suffixIcon: inkWell(
                                  onTap: () {},
                                  child: Icon(
                                    Icons.date_range,
                                    color: theme.hintColor,
                                  ),
                                ),
                              ),
                              sizeH25(),
                              TextFieldTitle(
                                label: CustomStrings.phone_number,
                                isVerified: true,
                              ),
                              textFormField(
                                context: context,
                                hintText: CustomStrings.phone_number,
                                funValidate: (val) =>
                                    Validator.validatePhoneNumber(val),
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                              ),
                              sizeH25(),
                              TextFieldTitle(
                                label: CustomStrings.email,
                                isVerified: true,
                              ),
                              textFormField(
                                context: context,
                                hintText: CustomStrings.email,
                                funValidate: (val) =>
                                    Validator.validateEmail(val),
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                              ),
                              sizeH25(),
                              TextFieldTitle(
                                label: CustomStrings.country,
                              ),
                              textFormField(
                                readOnly: true,
                                context: context,
                                hintText: CustomStrings.country,
                                funValidate: (val) =>
                                    Validator.fieldRequired(val),
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                                suffixIcon: DropDownIcon(onTap: () {}),
                              ),
                              sizeH25(),
                              TextFieldTitle(
                                label: CustomStrings.state,
                              ),
                              textFormField(
                                readOnly: true,
                                context: context,
                                hintText: CustomStrings.state,
                                funValidate: (val) =>
                                    Validator.fieldRequired(val),
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                                suffixIcon: DropDownIcon(onTap: () {}),
                              ),
                              sizeH25(),
                              TextFieldTitle(
                                label: CustomStrings.city,
                              ),
                              textFormField(
                                readOnly: true,
                                context: context,
                                hintText: CustomStrings.city,
                                funValidate: (val) =>
                                    Validator.fieldRequired(val),
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                                suffixIcon: DropDownIcon(onTap: () {}),
                              ),
                              sizeH25(),
                              TextFieldTitle(
                                label: CustomStrings.pincode,
                                isMendatory: false,
                              ),
                              textFormField(
                                context: context,
                                hintText: CustomStrings.pincode,
                                funValidate: (val) {
                                  return null;
                                },
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                              ),
                            ],
                          ))
                    ],
                  ),
                ),
              ),
            ),
            CP(
              v: 16,
              h: 16,
              child: ThemeButton(
                onTap: () {
                  if (formKey.currentState!.validate()) {}
                },
                label: "Save Changes",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
