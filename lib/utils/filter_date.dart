import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/calendar_bottom_sheet.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class DateDisplayWidget extends StatelessWidget {
  final Function(Map) dateTimeValue;
  final String date;
  final CalenderType type;
  final DateTime? fromDate;
  final DateTime? toDate;
  final VoidCallback? onPreviousIconTap;
  final VoidCallback? onNextIconTap;
  final TabsType? tabsType;
  final bool isEnabled;
  final DateSelectType dateSelectType;

  const DateDisplayWidget({
    Key? key,
    required this.date,
    required this.dateTimeValue,
    required this.type,
    this.onNextIconTap,
    this.onPreviousIconTap,
    this.toDate,
    this.fromDate,
    this.tabsType,
    this.isEnabled = true,
    this.dateSelectType = DateSelectType.none,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isEnabled
          ? () {
              CalendarBottomSheet().show(
                context: context,
                type: type,
                toDate: toDate,
                fromDate: fromDate,
                tabsType: tabsType,
                dateSelectType: dateSelectType,
                onSelectedDate: (Map map) {
                  dateTimeValue(map);
                },
              );
            }
          : null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (onPreviousIconTap != null)
            Row(
              children: [
                RotatedBox(
                  quarterTurns: 2,
                  child: _buildForwardAndBackwardArrow(
                    callback: onPreviousIconTap!,
                    isForward: false,
                  ),
                ),
                _buildSpaceWidget(),
              ],
            ),
          SvgPicture.asset(
            "assets/images/svg/date_icon.svg",
            color: blueFilter,
          ),
          const SizedBox(width: 10),
          Padding(
            padding: SizeConfig.isTablet
                ? const EdgeInsets.all(8.0)
                : const EdgeInsets.all(0.0),
            child: GenericTextWithStyle(
              textAlign: TextAlign.center,
              text: date,
              textStyle: SizeConfig.isTablet
                  ? Theme.of(
                      context,
                    ).textTheme.displaySmall!.copyWith(color: dateColor)
                  : Theme.of(
                      context,
                    ).textTheme.bodyLarge!.copyWith(color: dateColor),
            ),
          ),
          if (onNextIconTap != null)
            Row(
              children: [
                _buildSpaceWidget(),
                _buildForwardAndBackwardArrow(callback: onNextIconTap!),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildForwardAndBackwardArrow({
    required VoidCallback callback,
    bool isForward = true,
  }) {
    return CircleArrow(
      type: type,
      dateSelectType: dateSelectType,
      voidCallback: () {
        callback();
      },
      iconData: Icons.arrow_forward_ios,
      dateTime: fromDate ?? DateTime.now(),
      isForward: isForward,
    );
  }

  Widget _buildSpaceWidget() {
    return SizeConfig.isTablet
        ? const SizedBox(width: 20)
        : const SizedBox(width: 5);
  }
}
