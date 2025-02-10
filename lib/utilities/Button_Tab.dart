import 'Utils.dart';
import 'Text_Button.dart';
import 'package:flutter/material.dart';
import 'RippleEffect/RippleEffectContainer.dart';

class ButtonTab extends StatelessWidget with text_with_button, utils {
  const ButtonTab(
      {super.key,
      required this.listValue,
      required this.backgroundColor,
      required this.textColorActive,
      required this.onIndexChanged,
      required this.currentIndex,
      required this.inActiveBackgroundColor,
      required this.textColorInActive,
      this.textSize,
      this.fontWeight,
      this.inActiveBorderColor,
      this.height,
      this.padding});
  final List<String> listValue;
  final Color backgroundColor;
  final Color textColorInActive;
  final Color textColorActive;
  final Color inActiveBackgroundColor;
  final ValueChanged<int> onIndexChanged;
  final int currentIndex;
  final double? textSize;
  final int? fontWeight;
  final Color? inActiveBorderColor;
  final double? height;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 34,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: listValue.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ClickEffect(
              onTap: () {
                onIndexChanged(index);
              },
              borderRadius: radius(50),
              child: Container(
                height: height ?? 34,
                padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: currentIndex == index
                        ? inActiveBackgroundColor
                        : backgroundColor,
                    borderRadius: radius(50),
                    border: currentIndex == index
                        ? null
                        : Border.all(
                            color: inActiveBorderColor ?? backgroundColor,
                            width: 1)),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      text(
                        text: listValue[index],
                        fontSize: textSize ?? 16,
                        textColor: currentIndex == index
                            ? textColorActive
                            : textColorInActive,
                        fontWeight: fontWeight ?? 1,
                      )
                    ]),
              ),
            ),
          );
        },
      ),
    );
  }
}
