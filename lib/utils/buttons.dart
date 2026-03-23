import 'package:flutter/material.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class SecondaryButton extends StatelessWidget {
  final String title;
  final Function() onTap;

  const SecondaryButton({Key? key, required this.title, required this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: graphBackgroundColor,
          side: BorderSide(width: 1.0, color: headLine2Color),
        ),
        child: GenericTextWithStyle(
          text: title,
          textAlign: TextAlign.center,
          textStyle: Theme.of(
            context,
          ).textTheme.headlineMedium!.copyWith(color: headLine2Color),
        ),
        onPressed: onTap,
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String title;
  final Function() onTap;
  final double? height;
  final TextStyle? titleStyle;
  final bool isEnabled;
  final Color? color;
  final bool isWidth;

  PrimaryButton({
    required this.title,
    required this.onTap,
    this.height,
    this.titleStyle,
    this.isEnabled = true,
    this.color,
    this.isWidth = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 50.0,
      width: isWidth ? SizeConfig.screenWidth : null,
      child: ElevatedButton(
        style: isEnabled
            ? ElevatedButton.styleFrom(backgroundColor: color ?? headLine2Color)
            : ElevatedButton.styleFrom(backgroundColor: inActiveColor),
        child: GenericTextWithStyle(
          text: title,
          textStyle: titleStyle ?? Theme.of(context).textTheme.displaySmall!,
        ),
        onPressed: () {
          _dismissFocusNode(context);
        },
      ),
    );
  }

  _dismissFocusNode(BuildContext context) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
    Future.delayed(const Duration(milliseconds: 100), () {
      onTap();
    });
  }
}

class BottomBarButton extends StatelessWidget {
  final String title;
  final Function() onTap;

  const BottomBarButton({Key? key, required this.title, required this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.isTablet ? 80 : 55.0,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: headLine2Color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0.0),
          ),
        ),
        child: GenericTextWithStyle(
          text: title,
          textStyle: Theme.of(context).textTheme.displaySmall!,
        ),
        onPressed: onTap,
      ),
    );
  }
}

class CancelActionButton extends StatelessWidget {
  final String title;
  final Function() onTap;
  final double? height;
  final bool status;

  const CancelActionButton({
    required this.title,
    required this.onTap,
    this.height,
    required this.status,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 50.0,
      width: 120,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: status ? headLine2Color : unSelectedColor,
          side: BorderSide(
            width: 1.0,
            color: headLine2Color,
          ),
        ),
        child: GenericTextWithStyle(
          text: title,
          textStyle: Theme.of(context)
              .textTheme
              .displaySmall!
              .copyWith(color: status ? whiteColor : headLine2Color),
        ),
        onPressed: onTap,
      ),
    );
  }
}
