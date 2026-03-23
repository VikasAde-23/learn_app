import 'package:flutter/material.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class TitleText extends StatelessWidget {
  final String title;
  final bool isMandatory;
  final Color? color;
  final FontWeight fontWeight;
  final TextAlign textAlign;

  const TitleText({
    Key? key,
    required this.title,
    this.isMandatory = false,
    this.color,
    this.fontWeight = FontWeight.w500,
    this.textAlign = TextAlign.start,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    TextStyle _textStyle = Theme.of(context).textTheme.bodyLarge!.copyWith(
      color: color ?? black17Color,
      fontWeight: fontWeight,
    );
    return Text.rich(
      TextSpan(
        text: '',
        children: <InlineSpan>[
          TextSpan(text: title, style: _textStyle),
          if (isMandatory)
            TextSpan(
              text: ' *',
              style: _textStyle.copyWith(color: color ?? redColor),
            ),
        ],
      ),
      textAlign: textAlign,
    );
  }
}

class SubTitleText extends StatelessWidget {
  final String title;
  final Color? color;
  final FontWeight? fontWeight;
  final bool isMandatory;
  final TextAlign? textAlign;
  final double? fontSize;

  const SubTitleText({
    Key? key,
    required this.title,
    this.color,
    this.fontWeight,
    this.isMandatory = false,
    this.textAlign,
    this.fontSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isMandatory) {
      return RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: title,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: color ?? secondary7AColor,
                fontWeight: fontWeight ?? FontWeight.w500,
              ),
            ),
            if (isMandatory)
              TextSpan(
                text: '*',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: redColor,
                  fontWeight: fontWeight ?? FontWeight.w500,
                ),
              ),
          ],
        ),
      );
    }
    return GenericTextWithStyle(
      text: title,
      textAlign: textAlign ?? TextAlign.start,
      textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
        fontSize: fontSize,
        color: color ?? secondary7AColor,
        fontWeight: fontWeight ?? FontWeight.w500,
      ),
    );
  }
}

class SubTitle extends StatelessWidget {
  final String title;
  final Color? color;
  final FontWeight? fontWeight;

  const SubTitle({Key? key, required this.title, this.color, this.fontWeight})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GenericTextWithStyle(
      text: title,
      textAlign: TextAlign.start,
      textStyle: Theme.of(context).textTheme.bodyLarge!.copyWith(
        color: color ?? secondary7AColor,
        fontWeight: fontWeight ?? FontWeight.w500,
      ),
    );
  }
}
