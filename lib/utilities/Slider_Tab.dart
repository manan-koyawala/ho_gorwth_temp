import 'Utils.dart';
import 'Text_Button.dart';
import 'package:flutter/material.dart';
import 'RippleEffect/RippleEffectContainer.dart';

class SliderTab extends StatelessWidget with text_with_button, utils {
  const SliderTab(
      {super.key,
      required this.onTap,
      required this.label,
      required this.slider,
      required this.activeColor,
      required this.inActiveColor,
      this.backgroundColor,
      required this.activeTextColor,
      required this.inActiveTextColor});
  final VoidCallback onTap;
  final String label;
  final bool slider;
  final Color activeColor;
  final Color inActiveColor;
  final Color? backgroundColor;
  final Color activeTextColor;
  final Color inActiveTextColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ClickEffect(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          height: 50,
          decoration: BoxDecoration(
              color: backgroundColor,
              border: Border(
                  bottom: BorderSide(
                      color: slider ? activeColor : inActiveColor,
                      width: 1.5))),
          child: text(
            text: label,
            fontSize: 16,
            textColor: slider ? activeTextColor : inActiveTextColor,
            fontWeight: 7,
          ),
        ),
      ),
    );
  }
}

class TabBarWidget extends StatelessWidget with text_with_button, utils {
  const TabBarWidget(
      {super.key,
      required this.onTap,
      required this.label,
      required this.slider,
      required this.activeColor,
      required this.inActiveColor,
      this.backgroundColor,
      required this.activeTextColor,
      required this.inActiveTextColor});
  final VoidCallback onTap;
  final String label;
  final bool slider;
  final Color activeColor;
  final Color inActiveColor;
  final Color? backgroundColor;
  final Color activeTextColor;
  final Color inActiveTextColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 50,
      decoration: BoxDecoration(
          color: backgroundColor,
          border: Border(
              bottom: BorderSide(
                  color: slider ? activeColor : inActiveColor, width: 1.5))),
      child: text(
        text: label,
        fontSize: 16,
        textColor: slider ? activeTextColor : inActiveTextColor,
        fontWeight: 7,
      ),
    );
  }
}
