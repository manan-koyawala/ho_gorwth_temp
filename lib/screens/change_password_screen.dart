import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/widgets/detailed_screen/course_content.dart';

class ChangePasswordScreen extends StatelessWidget
    with text_with_button, utils, formField {
  ChangePasswordScreen({super.key});

  final formKey = GlobalKey<FormState>();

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
              title: CustomStrings.change_password,
            ),
            sizeH(15),
            Expanded(
              child: SingleChildScrollView(
                child: CP(
                  h: 16,
                  child: Column(
                    children: [
                      Form(
                          key: formKey,
                          child: Column(
                            children: [
                              TextFieldTitle(
                                label: CustomStrings.new_pwd,
                              ),
                              textFormField(
                                context: context,
                                hintText: CustomStrings.enter_new_pwd,
                                funValidate: (val) =>
                                    Validator.fieldRequired(val),
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                              ),
                              sizeH25(),
                              TextFieldTitle(
                                label: CustomStrings.new_confirm,
                              ),
                              textFormField(
                                context: context,
                                hintText: CustomStrings.enter_new_confirm,
                                funValidate: (val) =>
                                    Validator.fieldRequired(val),
                                isborder: false,
                                fieldColor: theme.cardColor,
                                onClickColor: theme.cardColor,
                              ),
                            ],
                          )),
                      sizeH25(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        width: getScreenWidth(context),
                        decoration: BoxDecoration(
                          color: theme.brightness == Brightness.light
                              ? Colors.grey.shade200
                              : CustomColors.greyDark,
                          borderRadius: radius(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            text(
                                text: CustomStrings.password_rules_title,
                                fontSize: 20,
                                textColor: theme.cardColor),
                            sizeH10(),
                            text(
                                text: CustomStrings.password_rules_body,
                                fontSize: 16,
                                textColor: theme.cardColor),
                            sizeH25(),
                            CourseContent(
                                iconSize: 8,
                                icon: Icons.circle,
                                label: CustomStrings.rule_1),
                            sizeH10(),
                            CourseContent(
                                iconSize: 8,
                                icon: Icons.circle,
                                label: CustomStrings.rule_2),
                            sizeH10(),
                            CourseContent(
                                iconSize: 8,
                                icon: Icons.circle,
                                label: CustomStrings.rule_3),
                            sizeH10(),
                            CourseContent(
                                iconSize: 8,
                                icon: Icons.circle,
                                label: CustomStrings.rule_4),
                            sizeH25(),
                          ],
                        ),
                      )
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
                label: CustomStrings.send_otp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
