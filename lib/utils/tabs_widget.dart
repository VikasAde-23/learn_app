import 'package:flutter/material.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';

class TabWidget extends StatelessWidget {
  final int selectedTab;
  final Function(int) onTapSelectedTab;
  final List<String> tabTitles;
  final bool isScroll;

  const TabWidget({
    Key? key,
    required this.selectedTab,
    required this.onTapSelectedTab,
    required this.tabTitles,
    this.isScroll = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _tabsWidget(context: context);
  }

  Widget _tabsWidget({required BuildContext context}) {
    if (isScroll) {
      return Container(
        padding: const EdgeInsets.only(top: 13),
        height: 55,
        decoration: BoxDecoration(
            color: whiteColor,
            border:
                Border(bottom: BorderSide(color: timerTextColor, width: 0.2))),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: List.generate(
              tabTitles.length,
              (int index) {
                return TabButton(
                  label: tabTitles[index],
                  pageNumber: index,
                  onPressed: () {
                    onTapSelectedTab(index);
                  },
                  selectedPage: selectedTab,
                );
              },
            ),
          ),
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.only(top: 13),
      height: 55,
      decoration: BoxDecoration(
          color: whiteColor,
          border:
              Border(bottom: BorderSide(color: whiteColor, width: 0.2))),
      child: 
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: List.generate(
          tabTitles.length,
          (int index) {
            return TabButton(
              label: tabTitles[index],
              pageNumber: index,
              onPressed: () {
                onTapSelectedTab(index);
              },
              selectedPage: selectedTab,
            );
          },
        ),
      ),
    );
  }
}

class TabButton extends StatelessWidget {
  final String label;
  final int selectedPage;
  final int pageNumber;
  final Function() onPressed;

  const TabButton(
      {Key? key,
      required this.label,
      required this.selectedPage,
      required this.pageNumber,
      required this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: _buildButton(context),
    );
  }

  Widget _buildButton(BuildContext context) {
    Widget _widget = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: _getPadding(),
          child: Text(
            label,
            textAlign: TextAlign.center,
            overflow: TextOverflow.fade,
            style: _buildTextStyle(context),
          ),
        ),
        const Spacer(),
        Container(
          margin: _getPadding(),
          height: 5,
          width: _getTextWidget(context: context),
          decoration: _buildBoxDecoration(),
        )
      ],
    );

    return Container(
      child: _widget,
    );
  }

  EdgeInsets _getPadding() {
    EdgeInsets edgeInsets = const EdgeInsets.symmetric(horizontal: 16);
    return edgeInsets;
  }

  TextStyle _buildTextStyle(BuildContext context) {
    TextStyle _textStyle = Theme.of(context).textTheme.headlineMedium!;
    return _textStyle.copyWith(
        color: selectedPage == pageNumber ? headLine2Color : greyWhiteColor);
  }

  BoxDecoration _buildBoxDecoration() {
    return selectedPage == pageNumber
        ? BoxDecoration(
            borderRadius: const BorderRadius.only(
                topRight: Radius.circular(7.0), topLeft: Radius.circular(7.0)),
            color: headLine2Color,
          )
        : const BoxDecoration();
  }

  double _getTextWidget({required BuildContext context}) {
    TextPainter textPainter = TextPainter()
      ..text = TextSpan(text: label, style: _buildTextStyle(context))
      ..textDirection = TextDirection.ltr
      ..layout(minWidth: 0, maxWidth: SizeConfig.screenWidth);
    return textPainter.size.width;
  }
}
