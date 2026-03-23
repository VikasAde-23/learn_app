import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/extensions/date_extensions.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';

class GenericTextWithStyle extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  final TextAlign textAlign;

  const GenericTextWithStyle({
    this.text = '',
    required this.textStyle,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return Text(text, style: textStyle, textAlign: textAlign);
  }
}

OutlineInputBorder errorBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(5.0)),
    borderSide: BorderSide(width: 1.0, color: errorColor),
  );
}

OutlineInputBorder focusedBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(5.0)),
    borderSide: BorderSide(color: priceInputBorderColor),
  );
}

OutlineInputBorder enabledBorder({required bool isUserName}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(5.0)),
    borderSide: BorderSide(
      color: isUserName ? headLine1Color : priceInputBorderColor,
    ),
  );
}

InputDecoration priceInTextFieldInputDecoration({required String errorText}) {
  return InputDecoration(
    fillColor: Colors.white,
    filled: true,
    isDense: true,
    contentPadding: EdgeInsets.all(16),
    errorText: errorText,
    errorBorder: errorBorder(),
    focusedErrorBorder: errorBorder(),
    border: focusedBorder(),
    focusedBorder: focusedBorder(),
    enabledBorder: focusedBorder(),
  );
}

OutlineInputBorder disabledBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(5.0)),
    borderSide: BorderSide(width: 1.0, color: whiteColor),
  );
}

InputDecoration priceInTextInputDecoration(
  BuildContext context, {
  required bool isUserName,
  bool showError = true,
  bool showHintText = true,
}) {
  return InputDecoration(
    floatingLabelBehavior: FloatingLabelBehavior.auto,
    hintText: showHintText ? "0" : "",
    isCollapsed: true,
    contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 10.0),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(5.0)),
      borderSide: BorderSide(
        color: isUserName
            ? headLine1Color
            : showError
            ? errorColor
            : priceInputBorderColor,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(5.0)),
      borderSide: BorderSide(color: showError ? errorColor : Colors.green),
    ),
  );
}

class GenericProgressbar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Theme(
        child: CircularProgressIndicator(),
        data: Theme.of(context).copyWith(hintColor: headLine2Color),
      ),
      color: Colors.white,
    );
  }
}

class ContentSpaceWidget extends StatelessWidget {
  const ContentSpaceWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SizedBox(height: 10);
  }
}

class SymmetricWidgetPadding extends StatelessWidget {
  final Widget child;

  const SymmetricWidgetPadding({Key? key, required this.child})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    EdgeInsets _edgeInsets = const EdgeInsets.symmetric(
      vertical: 5,
      horizontal: 10,
    );
    if (SizeConfig.isTablet) {
      _edgeInsets = const EdgeInsets.symmetric(vertical: 10, horizontal: 15);
    }
    return Padding(padding: _edgeInsets, child: child);
  }
}

class DefaultUserProfilePic extends StatelessWidget {
  final double? width;
  final double? height;

  const DefaultUserProfilePic({Key? key, this.width, this.height})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/images/user_icon.svg',
      height: height ?? (SizeConfig.isTablet ? 60 : 50),
      width: width ?? (SizeConfig.isTablet ? 60 : 50),
    );
  }
}

class NoDataAvailableSvgWidget extends StatelessWidget {
  const NoDataAvailableSvgWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset('assets/images/no_data.svg', height: 150);
  }
}

class IgnoreWidget extends StatelessWidget {
  const IgnoreWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const IgnorePointer();
  }
}

class CircleArrow extends StatelessWidget {
  final IconData iconData;
  final VoidCallback voidCallback;
  final DateTime dateTime;
  final bool isForward;
  final DateSelectType dateSelectType;
  final CalenderType type;

  const CircleArrow({
    Key? key,
    required this.iconData,
    required this.voidCallback,
    required this.dateTime,
    this.isForward = true,
    required this.dateSelectType,
    required this.type,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool _enable =
        dateTime.isSameDay(dateSelectType: dateSelectType, type: type) &&
        isForward;
    Color _color = _enable ? greyTitleColor.withOpacity(0.50) : greyTitleColor;
    return GestureDetector(
      onTap: () => !_enable ? voidCallback() : null,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: SizeConfig.isTablet ? 20 : 5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: whiteColor,
          border: Border.all(color: priceBorderColor),
        ),
        padding: const EdgeInsets.all(5),
        child: Icon(
          iconData,
          color: _color,
          size: SizeConfig.isTablet ? 35 : 22,
        ),
      ),
    );
  }
}

class BoxContainer extends StatelessWidget {
  final Widget child;

  const BoxContainer({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      decoration: BoxDecoration(
        color: whiteColor,
        border: Border.all(color: timerTextColor, width: 0.2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: child,
      ),
    );
  }
}

class SpaceWidget extends StatelessWidget {
  const SpaceWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    EdgeInsets edgeInsets = const EdgeInsets.symmetric(vertical: 10);
    if (!SizeConfig.isTablet) {
      edgeInsets = const EdgeInsets.symmetric(vertical: 5);
    }
    return Padding(padding: edgeInsets);
  }
}

class ButtonWithTapEvent extends StatelessWidget {
  final String text;
  final VoidCallback? tapCallBack;
  final TextStyle? textStyle;
  final Color? backGroundColor;

  const ButtonWithTapEvent({
    Key? key,
    required this.text,
    this.tapCallBack,
    this.textStyle,
    this.backGroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return HeaderTitlePadding(
      child: Container(
        height: 56.0,
        width: double.infinity,
        child: MaterialButton(
          elevation: 0.5,
          shape: RoundedRectangleBorder(
            borderRadius: new BorderRadius.circular(5.0),
          ),
          child: GenericTextWithStyle(
            text: text,
            textStyle:
                textStyle ??
                Theme.of(context).textTheme.titleSmall!.copyWith(
                  letterSpacing: 1.5,
                  color: whiteColor,
                ),
          ),
          color: backGroundColor ?? headLine2Color,
          onPressed: tapCallBack,
        ),
      ),
    );
  }
}

class HeaderTitlePadding extends StatelessWidget {
  final Widget child;

  const HeaderTitlePadding({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
      child: child,
    );
  }
}
