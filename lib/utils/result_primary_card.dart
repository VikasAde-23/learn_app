import 'package:flutter/material.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class ResultPrimaryCard extends StatelessWidget {
  final String title;
  final Widget child;
  final bool isMargin;
  final bool isBorderRadius;

  const ResultPrimaryCard({
    Key? key,
    required this.title,
    required this.child,
    this.isMargin = true,
    this.isBorderRadius = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: isMargin
          ? const EdgeInsets.symmetric(horizontal: 10, vertical: 10)
          : EdgeInsets.zero,
      decoration: BoxDecoration(
        border: Border.all(color: priceBorderColor),
        color: whiteColor,
        borderRadius: isBorderRadius
            ? BorderRadius.circular(10)
            : BorderRadius.zero,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: graphBackgroundColor,
              border: Border.all(color: priceBorderColor),
              borderRadius: isBorderRadius
                  ? BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    )
                  : BorderRadius.zero,
            ),
            alignment: Alignment.centerLeft,
            child: GenericTextWithStyle(
              text: title,
              textStyle: Theme.of(
                context,
              ).textTheme.headlineMedium!.copyWith(color: blackColor),
            ),
          ),
          const ContentSpaceWidget(),
          child,
        ],
      ),
    );
  }
}
