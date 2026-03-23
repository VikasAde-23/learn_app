library flutter_calendar_dooboo;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:learn_app/learn_calender/classes/event.dart';
import 'package:learn_app/learn_calender/classes/event_list.dart';
import 'package:learn_app/learn_calender/classes/multiple_marked_dates.dart';
import 'package:learn_app/learn_calender/src/month_calendar_header.dart';
import 'package:learn_app/learn_calender/src/weekday_row.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/extensions/date_extensions.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/month_picker.dart';

typedef MarkedDateIconBuilder<T> = Widget? Function(T event);
typedef void OnDayLongPressed(DateTime day);

/// This builder is called for every day in the calendar.
/// If you want to build only few custom day containers, return null for the days you want to leave with default looks
/// All characteristics like circle border are also applied to the custom day container [DayBuilder] provides.
/// (if supplied function returns null, Calendar's function will be called for [day]).
/// [isSelectable] - is between [CalendarCarousel.minSelectedDate] and [CalendarCarousel.maxSelectedDate]
/// [index] - DOES NOT equal day number! Index of the day built in current visible field
/// [isSelectedDay] - if the day is selected
/// [isToday] - if the day is similar to [DateTime.now()]
/// [isPrevMonthDay] - if the day is from previous month
/// [textStyle] - text style that would have been applied by the calendar if it was to build the day.
/// Example: if the user provided [CalendarCarousel.todayTextStyle] and [isToday] is true,
///   [CalendarCarousel.todayTextStyle] would be sent into [DayBuilder]'s [textStyle]. If user didn't
///   provide it, default [CalendarCarousel]'s textStyle would be sent. Same applies to all text styles like
///   [CalendarCarousel.prevDaysTextStyle], [CalendarCarousel.daysTextStyle] etc.
/// [isNextMonthDay] - if the day is from next month
/// [isThisMonthDay] - if the day is from next month
/// [day] - day being built.
typedef Widget? DayBuilder(
  bool isSelectable,
  int index,
  bool isSelectedDay,
  bool isToday,
  bool isPrevMonthDay,
  TextStyle textStyle,
  bool isNextMonthDay,
  bool isThisMonthDay,
  DateTime day,
);

/// This builder is called for every weekday container (7 times, from Mon to Sun).
/// [weekday] - weekday built, from 0 to 6.
/// [weekdayName] - string representation of the weekday (Mon, Tue, Wed, etc).
typedef Widget WeekdayBuilder(int weekday, String weekdayName);

class CalendarCarousel<T extends EventInterface> extends StatefulWidget {
  final double viewportFraction;
  final TextStyle? prevDaysTextStyle;
  final TextStyle? daysTextStyle;
  final TextStyle? nextDaysTextStyle;
  final Color prevMonthDayBorderColor;
  final Color thisMonthDayBorderColor;
  final Color nextMonthDayBorderColor;
  final double dayPadding;
  final double height;
  final double width;
  final TextStyle? todayTextStyle;
  final Color dayButtonColor;
  final Color todayBorderColor;
  final Color todayButtonColor;
  final DateTime? selectedDateTime;
  final DateTime? targetDateTime;
  final TextStyle? selectedDayTextStyle;
  final Color selectedDayButtonColor;
  final Color selectedDayBorderColor;
  final bool? daysHaveCircularBorder;
  final bool disableDayPressed;
  final Function(DateTime, List<T>)? onDayPressed;
  final Function(DateTime, DateTime)? incrementDecrementPassed;

  // final Function(DateTime)? updateCustomEndDate;
  final TextStyle? weekdayTextStyle;
  final Color iconColor;
  final TextStyle? headerTextStyle;
  final String? headerText;
  final TextStyle? weekendTextStyle;
  final EventList<T>? markedDatesMap;
  final bool weekSelector;
  final bool customSelector;

  /// Change `makredDateWidget` when `markedDateShowIcon` is set to false.
  final Widget? markedDateWidget;

  /// Change `ShapeBorder` when `markedDateShowIcon` is set to false.
  final ShapeBorder? markedDateCustomShapeBorder;

  /// Change `TextStyle` when `markedDateShowIcon` is set to false.
  final TextStyle? markedDateCustomTextStyle;

  /// Icon will overlap the [Day] widget when `markedDateShowIcon` is set to true.
  /// This will also make below parameters work.
  final bool markedDateShowIcon;
  final Color? markedDateIconBorderColor;
  final int markedDateIconMaxShown;
  final double markedDateIconMargin;
  final double markedDateIconOffset;
  final MarkedDateIconBuilder<T>? markedDateIconBuilder;

  /// null - no indicator, true - show the total events, false - show the total of hidden events
  final bool? markedDateMoreShowTotal;
  final Decoration? markedDateMoreCustomDecoration;
  final TextStyle? markedDateMoreCustomTextStyle;
  final EdgeInsets headerMargin;
  final double childAspectRatio;
  final EdgeInsets weekDayMargin;
  final EdgeInsets weekDayPadding;
  final WeekdayBuilder? customWeekDayBuilder;
  final DayBuilder? customDayBuilder;
  final Color weekDayBackgroundColor;
  final bool weekFormat;
  final bool showWeekDays;
  final bool showHeader;
  final bool showHeaderButton;
  final MultipleMarkedDates? multipleMarkedDates;
  final Widget? leftButtonIcon;
  final Widget? rightButtonIcon;
  final ScrollPhysics? customGridViewPhysics;
  final Function(DateTime)? onCalendarChanged;
  final String locale;
  final int? firstDayOfWeek;
  final DateTime? minSelectedDate;
  final DateTime? maxSelectedDate;
  final TextStyle? inactiveDaysTextStyle;
  final TextStyle? inactiveWeekendTextStyle;
  final bool headerTitleTouchable;
  final Function(bool)? onHeaderPressed;
  final Function? onLeftArrowPressed;
  final Function? onRightArrowPressed;
  final WeekdayFormat weekDayFormat;
  final bool staticSixWeekFormat;
  final bool isScrollable;
  final Axis scrollDirection;
  final bool showOnlyCurrentMonthDate;
  final bool pageSnapping;
  final OnDayLongPressed? onDayLongPressed;
  final CrossAxisAlignment dayCrossAxisAlignment;
  final MainAxisAlignment dayMainAxisAlignment;
  final bool showIconBehindDayText;
  final ScrollPhysics pageScrollPhysics;
  final bool shouldShowTransform;
  final bool isEndDateSelectionEnabled;
  final DateTime? customEndDate;

  const CalendarCarousel({
    Key? key,
    this.viewportFraction = 1.0,
    this.prevDaysTextStyle,
    this.daysTextStyle,
    this.nextDaysTextStyle,
    this.prevMonthDayBorderColor = Colors.transparent,
    this.thisMonthDayBorderColor = Colors.transparent,
    this.nextMonthDayBorderColor = Colors.transparent,
    this.dayPadding = 2.0,
    this.height = double.infinity,
    this.width = double.infinity,
    this.todayTextStyle,
    this.dayButtonColor = Colors.transparent,
    this.todayBorderColor = Colors.red,
    this.todayButtonColor = Colors.red,
    this.selectedDateTime,
    this.targetDateTime,
    this.selectedDayTextStyle,
    this.selectedDayBorderColor = Colors.green,
    this.selectedDayButtonColor = Colors.green,
    this.daysHaveCircularBorder,
    this.disableDayPressed = false,
    this.onDayPressed,
    this.incrementDecrementPassed,
    // this.updateCustomEndDate,
    this.weekdayTextStyle = const TextStyle(),
    this.iconColor = Colors.blueAccent,
    this.headerTextStyle,
    this.headerText,
    this.weekendTextStyle,
    this.markedDatesMap,
    this.markedDateShowIcon = false,
    this.markedDateIconBorderColor,
    this.markedDateIconMaxShown = 2,
    this.markedDateIconMargin = 5.0,
    this.markedDateIconOffset = 5.0,
    this.weekSelector = false,
    this.customSelector = false,
    this.markedDateIconBuilder,
    this.markedDateMoreShowTotal,
    this.markedDateMoreCustomDecoration,
    this.markedDateCustomShapeBorder,
    this.markedDateCustomTextStyle,
    this.markedDateMoreCustomTextStyle,
    this.markedDateWidget,
    this.multipleMarkedDates,
    this.headerMargin = const EdgeInsets.symmetric(vertical: 0.0),
    this.childAspectRatio = 1.0,
    this.weekDayMargin = const EdgeInsets.only(bottom: 4.0),
    this.weekDayPadding = const EdgeInsets.all(0.0),
    this.weekDayBackgroundColor = Colors.transparent,
    this.customWeekDayBuilder,
    this.customDayBuilder,
    this.showWeekDays = true,
    this.weekFormat = false,
    this.showHeader = true,
    this.showHeaderButton = true,
    this.leftButtonIcon,
    this.rightButtonIcon,
    this.customGridViewPhysics,
    this.onCalendarChanged,
    this.locale = "en",
    this.firstDayOfWeek,
    this.minSelectedDate,
    this.maxSelectedDate,
    this.inactiveDaysTextStyle,
    this.inactiveWeekendTextStyle,
    this.headerTitleTouchable = false,
    this.onHeaderPressed,
    this.onLeftArrowPressed,
    this.onRightArrowPressed,
    this.weekDayFormat = WeekdayFormat.short,
    this.staticSixWeekFormat = false,
    this.isScrollable = true,
    this.scrollDirection = Axis.horizontal,
    this.showOnlyCurrentMonthDate = false,
    this.pageSnapping = false,
    this.onDayLongPressed,
    this.dayCrossAxisAlignment = CrossAxisAlignment.center,
    this.dayMainAxisAlignment = MainAxisAlignment.center,
    this.showIconBehindDayText = false,
    this.pageScrollPhysics = const ScrollPhysics(),
    this.shouldShowTransform = true,
    this.isEndDateSelectionEnabled = false,
    this.customEndDate,
  }) : super(key: key);

  @override
  _CalendarState<T> createState() => _CalendarState<T>();
}

enum WeekdayFormat {
  weekdays,
  standalone,
  short,
  standaloneShort,
  narrow,
  standaloneNarrow,
}

class _CalendarState<T extends EventInterface>
    extends State<CalendarCarousel<T>> {
  late PageController _controller;
  late List<DateTime> _dates;
  late List<List<DateTime>> _weeks;
  DateTime _selectedDate = DateTime.now();
  late DateTime _targetDate;
  int _startWeekday = 0;
  int _endWeekday = 0;
  late DateFormat _localeDate;
  int _pageNum = 0;
  late DateTime minDate;
  late DateTime maxDate;
  late int decrementCount;
  late int incrementCount;
  DateTime? customEndDate;
  bool customEndDateSelected = false;
  bool showMonthPicker = false;
  DateTime dateSelection = DateTime.now();

  /// When FIRSTDAYOFWEEK is 0 in dart-intl, it represents Monday. However it is the second day in the arrays of Weekdays.
  /// Therefore we need to add 1 modulo 7 to pick the right weekday from intl. (cf. [GlobalMaterialLocalizations])
  late int firstDayOfWeek;

  late int selectedWeekDayIndex;

  /// If the setState called from this class, don't reload the selectedDate, but it should reload selected date if called from external class

  @override
  initState() {
    super.initState();
    initializeDateFormatting();

    minDate = widget.minSelectedDate ?? DateTime(2018);
    maxDate =
        widget.maxSelectedDate ??
        DateTime(
          DateTime.now().year + 1,
          DateTime.now().month,
          DateTime.now().day,
        );

    final selectedDateTime = widget.selectedDateTime;
    if (selectedDateTime != null) _selectedDate = selectedDateTime;
    customEndDate = widget.customEndDate;
    _init();

    /// setup pageController
    _controller = PageController(
      initialPage: this._pageNum,
      keepPage: true,
      viewportFraction: widget.viewportFraction,

      /// width percentage
    );
    if (widget.weekSelector) {
      updateWeekSelectorDates(widget.selectedDateTime!);
    }
    _localeDate = DateFormat.yMMM(widget.locale);
    firstDayOfWeek =
        widget.firstDayOfWeek ??
        (_localeDate.dateSymbols.FIRSTDAYOFWEEK + 1) % 7;

    _setDate();
  }

  @override
  void didUpdateWidget(CalendarCarousel<T> oldWidget) {
    if ((widget.targetDateTime != null &&
            widget.targetDateTime != _targetDate) ||
        widget.isEndDateSelectionEnabled !=
            oldWidget.isEndDateSelectionEnabled) {
      _init(
        isChanged:
            widget.isEndDateSelectionEnabled !=
            oldWidget.isEndDateSelectionEnabled,
      );
      customEndDate = widget.customEndDate;
      _setDate(_pageNum);
    }

    if ((widget.weekSelector != oldWidget.weekSelector) &&
        widget.weekSelector) {
      updateWeekSelectorDates(widget.selectedDateTime!);
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  dispose() {
    _controller.dispose();
    super.dispose();
  }

  updateWeekSelectorDates(DateTime selectedDateTime) {
    selectedWeekDayIndex = getDayIndexFrom(
      DateTime(
        selectedDateTime.year,
        selectedDateTime.month,
        selectedDateTime.day,
      ),
    );
    getDayIndexOfWeek(selectedWeekDayIndex);

    if (widget.weekSelector) {
      _selectedDate = DateTime(
        selectedDateTime.year,
        selectedDateTime.month,
        selectedDateTime.day - decrementCount,
      );
      customEndDate = DateTime(
        selectedDateTime.year,
        selectedDateTime.month,
        selectedDateTime.day + incrementCount,
      );
      checkWeeklyPickerValidation(
        _selectedDate,
        customEndDate!,
        selectedDateTime,
      );
    }
  }

  checkWeeklyPickerValidation(
    DateTime startDate,
    DateTime endDate,
    DateTime selectedDateTime,
  ) {
    int difference = customEndDate!.difference(DateTime.now()).inDays;
    int updatedIncrementCount = 0;
    if (difference > 0) {
      updatedIncrementCount = difference + 1;
    }
    customEndDate = DateTime(
      selectedDateTime.year,
      selectedDateTime.month,
      selectedDateTime.day + (incrementCount - updatedIncrementCount),
    );
  }

  _init({bool isChanged = false}) {
    final targetDateTime = widget.targetDateTime;
    if (targetDateTime != null) {
      if (targetDateTime.difference(minDate).inDays < 0) {
        _targetDate = minDate;
      } else if (targetDateTime.difference(maxDate).inDays > 0) {
        _targetDate = maxDate;
      } else {
        _targetDate = targetDateTime;
      }
    } else {
      if (widget.customSelector) {
        _targetDate = dateSelection;
      } else {
        _targetDate = _selectedDate;
      }
    }
    if (widget.weekFormat) {
      _pageNum = _targetDate.difference(_firstDayOfWeek(minDate)).inDays ~/ 7;
    } else {
      if (isChanged && widget.isEndDateSelectionEnabled) {
        if (widget.customEndDate != null) {
          _pageNum =
              (widget.customEndDate!.year - minDate.year) * 12 +
              widget.customEndDate!.month -
              minDate.month;
        }
      } else if (isChanged && !widget.isEndDateSelectionEnabled) {
        _pageNum =
            (_selectedDate.year - minDate.year) * 12 +
            _selectedDate.month -
            minDate.month;
      } else {
        _pageNum =
            (_targetDate.year - minDate.year) * 12 +
            _targetDate.month -
            minDate.month;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      child: Column(
        children: <Widget>[
          !showMonthPicker
              ? CalendarHeader(
                  showHeader: widget.showHeader,
                  headerMargin: EdgeInsets.symmetric(vertical: 10),
                  headerTitle: getHeaderText(),
                  headerTextStyle: widget.headerTextStyle,
                  showHeaderButtons: widget.showHeaderButton,
                  headerIconColor: widget.iconColor,
                  leftButtonIcon: widget.leftButtonIcon,
                  rightButtonIcon: widget.rightButtonIcon,
                  onLeftButtonPressed: () {
                    widget.onLeftArrowPressed?.call();

                    if (this._pageNum > 0) _setDate(this._pageNum - 1);
                  },
                  onRightButtonPressed: () {
                    widget.onRightArrowPressed?.call();

                    if (widget.weekFormat) {
                      if (this._weeks.length - 1 > this._pageNum) {
                        _setDate(this._pageNum + 1);
                      }
                    } else {
                      if (this._dates.length - 1 > this._pageNum) {
                        _setDate(this._pageNum + 1);
                      }
                    }
                  },
                  onHeaderTitlePressed: widget.customSelector
                      ? () {
                          widget.onHeaderPressed!(true);
                          _selectMonthYearFromPicker();
                        }
                      : null,
                )
              : const IgnorePointer(),
          showMonthPicker
              ? const IgnorePointer()
              : WeekdayRow(
                  firstDayOfWeek,
                  widget.customWeekDayBuilder,
                  showWeekdays: widget.showWeekDays,
                  weekdayFormat: widget.weekDayFormat,
                  weekdayMargin: widget.weekDayMargin,
                  weekdayPadding: widget.weekDayPadding,
                  weekdayBackgroundColor: widget.weekDayBackgroundColor,
                  weekdayTextStyle: widget.weekdayTextStyle,
                  localeDate: _localeDate,
                ),
          Expanded(
            child: PageView.builder(
              itemCount: widget.weekFormat
                  ? this._weeks.length
                  : this._dates.length,
              physics: widget.isScrollable
                  ? widget.pageScrollPhysics
                  : NeverScrollableScrollPhysics(),
              scrollDirection: widget.scrollDirection,
              onPageChanged: (index) {
                this._setDate(index);
              },
              controller: _controller,
              itemBuilder: (context, index) {
                if (widget.weekFormat) {
                  return weekBuilder(index);
                } else if (showMonthPicker) {
                  return monthBuilder(context);
                } else {
                  return builder(index);
                }
              },
              pageSnapping: widget.pageSnapping,
            ),
          ),
        ],
      ),
    );
  }

  getHeaderText() {
    if (widget.headerText != null) {
      return widget.headerText;
    } else {
      if (widget.weekFormat) {
        return _localeDate.format(this._weeks[this._pageNum].first);
      } else {
        return _localeDate.format(this._dates[this._pageNum]);
      }
    }
  }

  Widget getDefaultDayContainer(
    bool isSelectable,
    int index,
    bool isSelectedDay,
    bool isToday,
    bool isPrevMonthDay,
    TextStyle? textStyle,
    TextStyle defaultTextStyle,
    bool isNextMonthDay,
    bool isThisMonthDay,
    DateTime now,
  ) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Row(
        crossAxisAlignment: widget.dayCrossAxisAlignment,
        mainAxisAlignment: widget.dayMainAxisAlignment,
        children: <Widget>[
          DefaultTextStyle(
            style: getDefaultDayStyle(
              isSelectable,
              index,
              isSelectedDay,
              isToday,
              isPrevMonthDay,
              textStyle,
              defaultTextStyle,
              isNextMonthDay,
              isThisMonthDay,
            ),
            child: Text(
              '${now.day}',
              semanticsLabel: now.day.toString(),
              style: getDayStyle(
                isSelectable,
                index,
                isSelectedDay,
                isToday,
                isPrevMonthDay,
                textStyle,
                defaultTextStyle,
                isNextMonthDay,
                isThisMonthDay,
                now,
              ),
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget renderDay(
    bool isSelectable,
    int index,
    bool isSelectedDay,
    bool isToday,
    bool isPrevMonthDay,
    TextStyle? textStyle,
    TextStyle defaultTextStyle,
    bool isNextMonthDay,
    bool isThisMonthDay,
    DateTime now, {
    bool isInSelectedRange = false,
  }) {
    // If day is in Multiple selection mode, get its color
    bool isMultipleMarked = widget.multipleMarkedDates?.isMarked(now) ?? false;
    Color? multipleMarkedColor = widget.multipleMarkedDates?.getColor(now);

    final markedDatesMap = widget.markedDatesMap;
    return Container(
      margin: EdgeInsets.all(widget.dayPadding),
      child: GestureDetector(
        onLongPress: () => _onDayLongPressed(now),
        child: MaterialButton(
          color: getRenderDayColor(
            isSelectedDay,
            isToday,
            isMultipleMarked,
            multipleMarkedColor,
            isInSelectedRange,
          ),
          onPressed: widget.disableDayPressed ? null : () => _onDayPressed(now),
          padding: EdgeInsets.all(widget.dayPadding),
          shape: getRenderDayShape(
            markedDatesMap,
            now,
            isSelectedDay,
            isToday,
            isPrevMonthDay,
            isNextMonthDay,
          ),
          elevation: 0,
          child: Stack(
            children: widget.showIconBehindDayText
                ? <Widget>[
                    widget.markedDatesMap != null
                        ? _renderMarkedMapContainer(now)
                        : Container(),
                    getDayContainer(
                      isSelectable,
                      index,
                      isSelectedDay,
                      isToday,
                      isPrevMonthDay,
                      textStyle,
                      defaultTextStyle,
                      isNextMonthDay,
                      isThisMonthDay,
                      now,
                    ),
                  ]
                : <Widget>[
                    getDayContainer(
                      isSelectable,
                      index,
                      isSelectedDay,
                      isToday,
                      isPrevMonthDay,
                      textStyle,
                      defaultTextStyle,
                      isNextMonthDay,
                      isThisMonthDay,
                      now,
                    ),
                    widget.markedDatesMap != null
                        ? _renderMarkedMapContainer(now)
                        : Container(),
                  ],
          ),
        ),
      ),
    );
  }

  getRenderDayColor(
    isSelectedDay,
    isToday,
    isMultipleMarked,
    multipleMarkedColor,
    isInSelectedRange,
  ) {
    if (isInSelectedRange) {
      return unSelectedColor;
    } else if (isSelectedDay && widget.selectedDayButtonColor != null) {
      return widget.selectedDayButtonColor;
    } else if (isToday && widget.todayButtonColor != null) {
      return widget.todayButtonColor;
    } else if (isMultipleMarked) {
      return multipleMarkedColor;
    } else {
      return widget.dayButtonColor;
    }
  }

  getRenderDayShape(
    markedDatesMap,
    now,
    isSelectedDay,
    isToday,
    isPrevMonthDay,
    isNextMonthDay,
  ) {
    if (widget.markedDateCustomShapeBorder != null &&
        markedDatesMap != null &&
        markedDatesMap.getEvents(now).length > 0) {
      return widget.markedDateCustomShapeBorder;
    } else if (widget.daysHaveCircularBorder == null) {
      return const CircleBorder();
    } else if (widget.daysHaveCircularBorder ?? false) {
      return CircleBorder(
        side: BorderSide(
          color: getDayDecorationColor(
            isSelectedDay,
            isToday,
            isPrevMonthDay,
            isNextMonthDay,
          ),
        ),
      );
    } else {
      return RoundedRectangleBorder(
        side: BorderSide(
          color: getDayDecorationColor(
            isSelectedDay,
            isToday,
            isPrevMonthDay,
            isNextMonthDay,
          ),
        ),
      );
    }
  }

  getDayDecorationColor(
    isSelectedDay,
    isToday,
    isPrevMonthDay,
    isNextMonthDay,
  ) {
    if (isSelectedDay) {
      return widget.selectedDayBorderColor;
    } else if (isToday) {
      return widget.todayBorderColor;
    } else if (isPrevMonthDay) {
      return widget.prevMonthDayBorderColor;
    } else if (isNextMonthDay) {
      return widget.nextMonthDayBorderColor;
    } else {
      return widget.thisMonthDayBorderColor;
    }
  }

  monthBuilder(context) {
    return CustomMonthPicker(
      firstDate: DateTime(_selectedDate.year - 100, 5),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
      unSelectedDayButtonColor: inActiveColor,
      selectedDayButtonColor: headLine2Color,
      selectedDayTextStyle: Theme.of(
        context,
      ).textTheme.headlineMedium!.copyWith(color: whiteColor),
      yearTextStyle: Theme.of(
        context,
      ).textTheme.headlineMedium!.copyWith(color: black37Color),
      onDayPressed: (date) {
        setState(() {
          widget.onHeaderPressed!(false);
          dateSelection = date;
          showMonthPicker = false;
          _init();
          _setDate(_pageNum);
        });
      },
      calenderType: CalenderType.month,
    );
  }

  AnimatedBuilder builder(int slideIndex) {
    _startWeekday = _dates[slideIndex].weekday - firstDayOfWeek;
    if (_startWeekday == 7) {
      _startWeekday = 0;
    }
    _endWeekday =
        DateTime(
          _dates[slideIndex].year,
          _dates[slideIndex].month + 1,
          1,
        ).weekday -
        firstDayOfWeek;
    double screenWidth = MediaQuery.of(context).size.width;
    int totalItemCount = widget.staticSixWeekFormat
        ? 42
        : DateTime(
                _dates[slideIndex].year,
                _dates[slideIndex].month + 1,
                0,
              ).day +
              _startWeekday +
              (7 - _endWeekday);
    int year = _dates[slideIndex].year;
    int month = _dates[slideIndex].month;
    bool isInRange = false;
    bool differenceStatus = false;

    if (customEndDate != null) {
      final difference = _selectedDate.difference(customEndDate!).inDays;
      if (difference < 0) {
        differenceStatus = true;
      }
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        if (!widget.shouldShowTransform) {
          return child!;
        }
        double value = 1.0;
        if (_controller.position.haveDimensions) {
          value = _controller.page! - slideIndex;
          value = (1 - (value.abs() * .5)).clamp(0.0, 1.0);
        }

        return Center(
          child: SizedBox(
            height: Curves.easeOut.transform(value) * widget.height,
            width: Curves.easeOut.transform(value) * screenWidth,
            child: child,
          ),
        );
      },
      child: Stack(
        children: <Widget>[
          Positioned(
            child: Container(
              child: GridView.count(
                physics: widget.customGridViewPhysics,
                crossAxisCount: 7,
                childAspectRatio: widget.childAspectRatio,
                padding: EdgeInsets.zero,
                children: List.generate(
                  totalItemCount,

                  /// last day of month + weekday
                  (index) {
                    var selectedDateTime;
                    if (widget.weekSelector) {
                      selectedDateTime = _selectedDate;
                    } else {
                      selectedDateTime = widget.selectedDateTime;
                    }
                    int selectedWeekDayIndex = getDayIndexFrom(
                      DateTime(
                        selectedDateTime!.year,
                        selectedDateTime.month,
                        selectedDateTime.day,
                      ),
                    );

                    bool isToday =
                        DateTime.now().day == index + 1 - _startWeekday &&
                        DateTime.now().month == month &&
                        DateTime.now().year == year;
                    bool isSelectedDay;
                    // custom week picker
                    if (widget.weekSelector) {
                      isSelectedDay = getSelectedDateInRangeStatus(
                        (index + 1 - _startWeekday),
                        month,
                        year,
                        selectedDateTime,
                        customEndDate,
                      );
                    }
                    // Custom date picker
                    else if (widget.customSelector) {
                      if (widget.isEndDateSelectionEnabled) {
                        // to check whether date is selected.
                        DateTime selectedEndDateTime;
                        if (customEndDate != null) {
                          selectedEndDateTime = customEndDate!;
                        } else {
                          selectedEndDateTime = DateTime.now();
                        }
                        isSelectedDay = getCustomDateSelectionStatus(
                          (index + 1 - _startWeekday),
                          month,
                          year,
                          selectedDateTime,
                          selectedEndDateTime,
                        );

                        /*   // to check whether date is in range or not.
                      isInRange = getCustomDateRange(differenceStatus, index,
                          month, year, selectedDateTime, selectedEndDateTime);*/
                      }
                      // check whether start day is selected or not.
                      else {
                        isSelectedDay = getDateSelectionStatus(
                          (index + 1 - _startWeekday),
                          month,
                          year,
                          selectedDateTime,
                        );
                      }
                    }
                    //date picker
                    else {
                      isSelectedDay = getDateSelectionStatus(
                        (index + 1 - _startWeekday),
                        month,
                        year,
                        selectedDateTime,
                      );
                    }

                    bool isPrevMonthDay = index < _startWeekday;
                    bool isNextMonthDay =
                        index >=
                        (DateTime(year, month + 1, 0).day) + _startWeekday;
                    bool isThisMonthDay = !isPrevMonthDay && !isNextMonthDay;

                    DateTime now = DateTime(year, month, 1);
                    TextStyle? textStyle;
                    TextStyle defaultTextStyle;
                    if (isPrevMonthDay && !widget.showOnlyCurrentMonthDate) {
                      now = now.subtract(Duration(days: _startWeekday - index));
                      textStyle = widget.prevDaysTextStyle;
                      defaultTextStyle = Theme.of(
                        context,
                      ).textTheme.bodyMedium!.copyWith(color: timerTextColor);
                    } else if (isThisMonthDay) {
                      now = DateTime(year, month, index + 1 - _startWeekday);
                      textStyle = getDayTextStyle(isSelectedDay, isToday);
                      defaultTextStyle = getDayTextStyleFromThemeStyle(
                        isSelectedDay,
                        isToday,
                      );
                    } else if (!widget.showOnlyCurrentMonthDate) {
                      now = DateTime(year, month, index + 1 - _startWeekday);
                      textStyle = widget.nextDaysTextStyle;
                      defaultTextStyle = Theme.of(
                        context,
                      ).textTheme.bodyMedium!.copyWith(color: timerTextColor);
                    } else {
                      return Container();
                    }
                    final markedDatesMap = widget.markedDatesMap;
                    if (widget.markedDateCustomTextStyle != null &&
                        markedDatesMap != null &&
                        markedDatesMap.getEvents(now).length > 0) {
                      textStyle = widget.markedDateCustomTextStyle;
                    }
                    bool isSelectable = true;
                    if (now.millisecondsSinceEpoch <
                        minDate.millisecondsSinceEpoch) {
                      isSelectable = false;
                    } else if (now.millisecondsSinceEpoch >
                        maxDate.millisecondsSinceEpoch) {
                      isSelectable = false;
                    }
                    return renderDay(
                      isSelectable,
                      index,
                      isSelectedDay,
                      isToday,
                      isPrevMonthDay,
                      textStyle,
                      defaultTextStyle,
                      isNextMonthDay,
                      isThisMonthDay,
                      now,
                      isInSelectedRange: isInRange,
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  getWeekPickerSelectionStatus(date) {
    return (date <= customEndDate?.day);
  }

  getCustomDateRange(
    bool differenceStatus,
    int index,
    month,
    year,
    DateTime selectedDateTime,
    DateTime selectedEndDateTime,
  ) {
    if (!differenceStatus) {
      return getSelectedDateInRangeStatusForNegative(
        (index + 1 - _startWeekday),
        month,
        year,
        selectedDateTime,
        selectedEndDateTime,
      );
    } else {
      return getSelectedDateInRangeStatus(
        (index + 1 - _startWeekday),
        month,
        year,
        selectedDateTime,
        selectedEndDateTime,
      );
    }
  }

  getDateSelectionStatus(date, month, year, selectedDateTime) {
    return (selectedDateTime != null &&
        selectedDateTime.year == year &&
        selectedDateTime.month == month &&
        selectedDateTime.day == date);
  }

  getCustomDateSelectionStatus(
    date,
    month,
    year,
    selectedDateTime,
    selectedEndDateTime,
  ) {
    return (selectedEndDateTime != null &&
        selectedEndDateTime.year == year &&
        selectedEndDateTime.month == month &&
        (selectedEndDateTime.day == date));
  }

  getSelectedDateInRangeStatusForNegative(
    date,
    month,
    year,
    selectedDateTime,
    selectedEndDateTime,
  ) {
    return (selectedEndDateTime != null &&
        (year >= selectedEndDateTime.year && year <= selectedDateTime.year) &&
        getMonthInRangeStatusForNegative(
          month,
          year,
          selectedDateTime,
          selectedEndDateTime,
          date,
        ));
  }

  getSelectedDateInRangeStatus(
    date,
    month,
    year,
    selectedDateTime,
    selectedEndDateTime,
  ) {
    return (selectedEndDateTime != null &&
        (year <= selectedEndDateTime.year && year >= selectedDateTime.year) &&
        getMonthInRangeStatus(
          month,
          year,
          selectedDateTime,
          selectedEndDateTime,
          date,
        ));
  }

  getMonthInRangeStatus(
    month,
    year,
    DateTime startDate,
    DateTime endDate,
    date,
  ) {
    if (startDate.year != endDate.year) {
      if (year == startDate.year) {
        return (month >= startDate.month &&
            month <= 12 &&
            getDateInRangeStatus(date, startDate, endDate, month, year));
      } else if (year == endDate.year) {
        return (month <= endDate.month &&
            getDateInRangeStatus(date, startDate, endDate, month, year));
      } else {
        return (year >= startDate.year && year <= endDate.year);
      }
    } else {
      return (month <= endDate.month && month >= startDate.month) &&
          getDateInRangeStatus(date, startDate, endDate, month, year);
    }
  }

  getDateInRangeStatus(
    date,
    DateTime startDate,
    DateTime endDate,
    month,
    year,
  ) {
    if (startDate.month != endDate.month) {
      if (month == startDate.month) {
        return (date >= startDate.day);
      } else if (month == endDate.month) {
        return (date <= endDate.day);
      } else {
        int daysInMonth = getMonthDays(month, year);
        return (date <= daysInMonth);
      }
    } else {
      return (date >= startDate.day && date <= endDate.day);
    }
  }

  getMonthInRangeStatusForNegative(
    month,
    year,
    DateTime startDate,
    DateTime endDate,
    date,
  ) {
    if (startDate.year != endDate.year) {
      if (year == startDate.year) {
        return (month <= startDate.month &&
            getDateInRangeStatusForNegative(
              date,
              startDate,
              endDate,
              month,
              year,
            ));
      } else if (year == endDate.year) {
        return (month >= endDate.month &&
            month <= 12 &&
            getDateInRangeStatusForNegative(
              date,
              startDate,
              endDate,
              month,
              year,
            ));
      } else {
        return (year <= startDate.year && year >= endDate.year);
      }
    } else {
      return (month >= endDate.month && month <= startDate.month) &&
          getDateInRangeStatusForNegative(
            date,
            startDate,
            endDate,
            month,
            year,
          );
    }
  }

  getDateInRangeStatusForNegative(
    date,
    DateTime startDate,
    DateTime endDate,
    month,
    year,
  ) {
    if (startDate.month != endDate.month) {
      if (month == startDate.month) {
        return (date < startDate.day);
      } else if (month == endDate.month) {
        return (date > endDate.day);
      } else {
        int daysInMonth = getMonthDays(month, year);
        return (date <= daysInMonth);
      }
    } else {
      return (date < startDate.day && date > endDate.day);
    }
  }

  getDayTextStyle(isSelectedDay, isToday) {
    if (isSelectedDay) {
      return widget.selectedDayTextStyle;
    } else if (isToday) {
      return widget.todayTextStyle;
    } else {
      return widget.daysTextStyle;
    }
  }

  getDayTextStyleFromThemeStyle(isSelectedDay, isToday) {
    return Theme.of(context).textTheme.bodyMedium!.copyWith(color: whiteColor);
  }

  getCustomEndDate(DateTime selectedDateTime, index, _startWeekday) {
    if (customEndDate != null) {
      return customEndDate?.day == index + 1 - _startWeekday;
    } else {
      return false;
    }
  }

  getDayIndexOfWeek(int dayIndex) {
    switch (dayIndex) {
      case 1:
        incrementCount = 6;
        decrementCount = 0;
        break;
      case 2:
        incrementCount = 5;
        decrementCount = 1;
        break;
      case 3:
        incrementCount = 4;
        decrementCount = 2;
        break;
      case 4:
        incrementCount = 3;
        decrementCount = 3;
        break;
      case 5:
        incrementCount = 2;
        decrementCount = 4;
        break;
      case 6:
        incrementCount = 1;
        decrementCount = 5;
        break;
      case 7:
        incrementCount = 0;
        decrementCount = 6;
        break;
    }
  }

  updateIncrementCounter(startDateDifferenceOfNow, differenceEndDate) {
    if (startDateDifferenceOfNow == 0) {
      incrementCount = startDateDifferenceOfNow;
    } else if (incrementCount >= differenceEndDate) {
      if (incrementCount >= startDateDifferenceOfNow) {
        incrementCount = startDateDifferenceOfNow;
      } else {
        incrementCount = differenceEndDate;
      }
    } else {
      if (incrementCount >= startDateDifferenceOfNow) {
        incrementCount = startDateDifferenceOfNow;
      }
    }
  }

  selectWeekStatusOnPressed(dayIndexWeek, DateTime selectedDay) {
    getDayIndexOfWeek(dayIndexWeek);
    _selectedDate = DateTime(
      selectedDay.year,
      selectedDay.month,
      selectedDay.day - decrementCount,
    );
    customEndDate = DateTime(
      selectedDay.year,
      selectedDay.month,
      selectedDay.day + incrementCount,
    );
    checkWeeklyPickerValidation(_selectedDate, customEndDate!, selectedDay);
  }

  getDayIndexFrom(DateTime date) {
    String dateFormat = DateFormat('EEEE', 'en').format(date);
    switch (dateFormat) {
      case "Monday":
        return 2;
      case "Tuesday":
        return 3;
      case "Wednesday":
        return 4;
      case "Thursday":
        return 5;
      case "Friday":
        return 6;
      case "Saturday":
        return 7;
      case "Sunday":
        return 1;
      default:
        return 7;
    }
  }

  AnimatedBuilder weekBuilder(int slideIndex) {
    double screenWidth = SizeConfig.screenWidth;
    List<DateTime> weekDays = _weeks[slideIndex];

    weekDays = weekDays
        .map((weekDay) => weekDay.add(Duration(days: firstDayOfWeek)))
        .toList();

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        double value = 1.0;
        if (_controller.position.haveDimensions) {
          value = _controller.page! - slideIndex;
          value = (1 - (value.abs() * .5)).clamp(0.0, 1.0);
        }

        return Center(
          child: SizedBox(
            height: Curves.easeOut.transform(value) * widget.height,
            width: Curves.easeOut.transform(value) * screenWidth,
            child: child,
          ),
        );
      },
      child: Stack(
        children: <Widget>[
          Positioned(
            child: GridView.count(
              physics: widget.customGridViewPhysics,
              crossAxisCount: 7,
              childAspectRatio: widget.childAspectRatio,
              padding: EdgeInsets.zero,
              children: List.generate(weekDays.length, (index) {
                /// last day of month + weekday
                bool isToday =
                    weekDays[index].day == DateTime.now().day &&
                    weekDays[index].month == DateTime.now().month &&
                    weekDays[index].year == DateTime.now().year;
                bool isSelectedDay =
                    _selectedDate.year == weekDays[index].year &&
                    _selectedDate.month == weekDays[index].month &&
                    _selectedDate.day == weekDays[index].day;
                bool isPrevMonthDay =
                    weekDays[index].month < this._targetDate.month;
                bool isNextMonthDay =
                    weekDays[index].month > this._targetDate.month;
                bool isThisMonthDay = !isPrevMonthDay && !isNextMonthDay;

                DateTime now = DateTime(
                  weekDays[index].year,
                  weekDays[index].month,
                  weekDays[index].day,
                );
                TextStyle? textStyle;
                TextStyle defaultTextStyle;
                if (isPrevMonthDay && !widget.showOnlyCurrentMonthDate) {
                  textStyle = widget.prevDaysTextStyle;
                  defaultTextStyle = Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: timerTextColor);
                } else if (isThisMonthDay) {
                  textStyle = getMonthDayTextStyle(isSelectedDay, isToday);
                  defaultTextStyle = getMonthDayTextStyleFromTheme(
                    isSelectedDay,
                    isToday,
                  );
                } else if (!widget.showOnlyCurrentMonthDate) {
                  textStyle = widget.nextDaysTextStyle;
                  defaultTextStyle = Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: timerTextColor);
                } else {
                  return Container();
                }
                bool isSelectable = true;
                if (now.millisecondsSinceEpoch <
                    minDate.millisecondsSinceEpoch) {
                  isSelectable = false;
                } else if (now.millisecondsSinceEpoch >
                    maxDate.millisecondsSinceEpoch) {
                  isSelectable = false;
                }
                return renderDay(
                  isSelectable,
                  index,
                  isSelectedDay,
                  isToday,
                  isPrevMonthDay,
                  textStyle,
                  defaultTextStyle,
                  isNextMonthDay,
                  isThisMonthDay,
                  now,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  getMonthDayTextStyle(isSelectedDay, isToday) {
    if (isSelectedDay) {
      return widget.selectedDayTextStyle;
    } else if (isToday) {
      return widget.todayTextStyle;
    } else {
      return widget.daysTextStyle;
    }
  }

  getMonthDayTextStyleFromTheme(isSelectedDay, isToday) {
    return Theme.of(context).textTheme.bodyMedium!.copyWith(color: whiteColor);
  }

  List<DateTime> _getDaysInWeek([DateTime? selectedDate]) {
    if (selectedDate == null) selectedDate = new DateTime.now();

    var firstDayOfCurrentWeek = _firstDayOfWeek(selectedDate);
    var lastDayOfCurrentWeek = _lastDayOfWeek(selectedDate);

    return _daysInRange(firstDayOfCurrentWeek, lastDayOfCurrentWeek).toList();
  }

  DateTime _firstDayOfWeek(DateTime date) {
    var day = _createUTCMiddayDateTime(date);
    return day.subtract(new Duration(days: date.weekday % 7));
  }

  DateTime _lastDayOfWeek(DateTime date) {
    var day = _createUTCMiddayDateTime(date);
    return day.add(new Duration(days: 7 - day.weekday % 7));
  }

  DateTime _createUTCMiddayDateTime(DateTime date) {
    // Magic const: 12 is to maintain compatibility with date_utils
    return new DateTime.utc(date.year, date.month, date.day, 12, 0, 0);
  }

  Iterable<DateTime> _daysInRange(DateTime start, DateTime end) {
    var offset = start.timeZoneOffset;

    return List<int>.generate(end.difference(start).inDays, (i) => i + 1).map((
      int i,
    ) {
      var d = start.add(Duration(days: i - 1));

      var timeZoneDiff = d.timeZoneOffset - offset;
      if (timeZoneDiff.inSeconds != 0) {
        offset = d.timeZoneOffset;
        d = d.subtract(new Duration(seconds: timeZoneDiff.inSeconds));
      }
      return d;
    });
  }

  void _onDayLongPressed(DateTime picked) {
    widget.onDayLongPressed?.call(picked);
  }

  void _onDayPressed(DateTime picked) {
    if (picked.millisecondsSinceEpoch < minDate.millisecondsSinceEpoch) return;
    if (picked.millisecondsSinceEpoch > maxDate.millisecondsSinceEpoch) return;

    /*if (widget.customSelector && customEndDateSelected) {
      setState(() {
        customEndDate = picked;
        customEndDateSelected = false;
      });
    } else {
      setState(() {
        _selectedDate = picked;
        customEndDate = null;
        customEndDateSelected = true;
      });
    }*/

    if (widget.isEndDateSelectionEnabled) {
      customEndDate = picked;
    } else {
      setState(() {
        _selectedDate = picked;
        customEndDate = null;
        customEndDateSelected = true;
      });
    }

    if (widget.weekSelector) {
      int selectedWeekDayIndex = getDayIndexFrom(
        DateTime(picked.year, picked.month, picked.day),
      );

      selectWeekStatusOnPressed(selectedWeekDayIndex, picked);
    }

    if (customEndDateSelected) {
      widget.onDayPressed?.call(
        picked,
        widget.markedDatesMap?.getEvents(picked) ?? const [],
      );
    }
    // if (widget.customSelector && customEndDate != null) {
    //   widget.updateCustomEndDate!(customEndDate!);
    // }

    if (widget.weekSelector) {
      widget.incrementDecrementPassed!(_selectedDate, customEndDate!);
    }
  }

  _selectMonthYearFromPicker() {
    setState(() {
      showMonthPicker = true;
    });
  }

  Future<Null> _selectDateFromPicker() async {
    DateTime? selected = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: minDate,
      lastDate: maxDate,
    );

    if (selected != null) {
      // updating selected date range based on selected week
      setState(() {
        _selectedDate = selected;
      });
      widget.onDayPressed?.call(
        selected,
        widget.markedDatesMap?.getEvents(selected) ?? const [],
      );
    }
  }

  void _setDatesAndWeeks() {
    /// Setup default calendar format
    List<DateTime> date = [];
    int currentDateIndex = 0;
    for (
      int _cnt = 0;
      0 >=
          DateTime(
            minDate.year,
            minDate.month + _cnt,
          ).difference(DateTime(maxDate.year, maxDate.month)).inDays;
      _cnt++
    ) {
      date.add(DateTime(minDate.year, minDate.month + _cnt, 1));
      if (0 ==
          date.last
              .difference(
                DateTime(this._targetDate.year, this._targetDate.month),
              )
              .inDays) {
        currentDateIndex = _cnt;
      }
    }

    /// Setup week-only format
    List<List<DateTime>> week = [];
    for (
      int _cnt = 0;
      0 >=
          minDate
              .add(Duration(days: 7 * _cnt))
              .difference(maxDate.add(Duration(days: 7)))
              .inDays;
      _cnt++
    ) {
      week.add(_getDaysInWeek(minDate.add(new Duration(days: 7 * _cnt))));
    }

    _startWeekday = date[currentDateIndex].weekday - firstDayOfWeek;
    if (_startWeekday == 7) {
      _startWeekday = 0;
    }
    _endWeekday =
        DateTime(
          date[currentDateIndex].year,
          date[currentDateIndex].month + 1,
          1,
        ).weekday -
        firstDayOfWeek;
    this._dates = date;
    this._weeks = week;
  }

  void _setDate([int page = -1]) {
    if (page == -1) {
      setState(() {
        _setDatesAndWeeks();
      });
    } else {
      if (widget.weekFormat) {
        setState(() {
          this._pageNum = page;
          this._targetDate = this._weeks[page].first;
        });

        _controller.animateToPage(
          page,
          duration: Duration(milliseconds: 1),
          curve: Threshold(0.0),
        );
      } else {
        setState(() {
          this._pageNum = page;
          this._targetDate = this._dates[page];
          _startWeekday = _dates[page].weekday - firstDayOfWeek;
          _endWeekday = _lastDayOfWeek(_dates[page]).weekday - firstDayOfWeek;
        });
        _controller.animateToPage(
          page,
          duration: Duration(milliseconds: 1),
          curve: Threshold(0.0),
        );
      }

      //call callback
      final onCalendarChanged = widget.onCalendarChanged;
      if (onCalendarChanged != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          onCalendarChanged(
            !widget.weekFormat
                ? this._dates[page]
                : this._weeks[page][firstDayOfWeek],
          );
        });
      }
    }
  }

  Widget _renderMarkedMapContainer(DateTime now) {
    if (widget.markedDateShowIcon) {
      return Stack(children: _renderMarkedMap(now));
    } else {
      return Container(
        padding: EdgeInsets.only(bottom: 4.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: _renderMarkedMap(now),
        ),
      );
    }
  }

  final Widget defaultMarkedDateWidget = Container(
    margin: EdgeInsets.symmetric(horizontal: 1.0),
    color: dateColor,
    height: 4.0,
    width: 4.0,
  );

  List<Widget> _renderMarkedMap(DateTime now) {
    final markedEvents = widget.markedDatesMap?.getEvents(now) ?? [];
    final markedDateIconBuilder = widget.markedDateIconBuilder;
    final markedDateWidget = widget.markedDateWidget;
    final markedDateMoreShowTotal = widget.markedDateMoreShowTotal;
    final markedDateMoreCustomTextStyle = widget.markedDateMoreCustomTextStyle;
    final markedDateIconMargin = widget.markedDateIconMargin;
    final markedDateShowIcon = widget.markedDateShowIcon;
    final markedDateIconMaxShown = widget.markedDateIconMaxShown;
    final markedDateIconOffset = widget.markedDateIconOffset;
    final markedDateMoreCustomDecoration =
        widget.markedDateMoreCustomDecoration;

    if (markedEvents.length > 0) {
      List<Widget> tmp = [];
      int count = 0;
      int eventIndex = 0;
      double offset = 0.0;
      double padding = markedDateIconMargin;
      markedEvents.forEach((T event) {
        if (markedDateShowIcon) {
          if (tmp.length > 0 && tmp.length < markedDateIconMaxShown) {
            offset += markedDateIconOffset;
          }
          if (tmp.length < markedDateIconMaxShown &&
              markedDateIconBuilder != null) {
            tmp.add(
              Center(
                child: new Container(
                  padding: EdgeInsets.only(
                    top: padding + offset,
                    left: padding + offset,
                    right: padding - offset,
                    bottom: padding - offset,
                  ),
                  child: markedDateIconBuilder(event),
                ),
              ),
            );
          } else {
            count++;
          }
          if (count > 0 && markedDateMoreShowTotal != null) {
            tmp.add(
              Positioned(
                bottom: 0.0,
                right: 0.0,
                child: Container(
                  padding: EdgeInsets.all(4.0),
                  width: markedDateMoreShowTotal ? 18 : null,
                  height: markedDateMoreShowTotal ? 18 : null,
                  decoration: markedDateMoreCustomDecoration == null
                      ? new BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.all(
                            Radius.circular(1000.0),
                          ),
                        )
                      : markedDateMoreCustomDecoration,
                  child: Center(
                    child: Text(
                      markedDateMoreShowTotal
                          ? (count + markedDateIconMaxShown).toString()
                          : (count.toString() + '+'),
                      semanticsLabel: markedDateMoreShowTotal
                          ? (count + markedDateIconMaxShown).toString()
                          : (count.toString() + '+'),
                      style: markedDateMoreCustomTextStyle == null
                          ? TextStyle(
                              fontSize: 9.0,
                              color: Colors.white,
                              fontWeight: FontWeight.normal,
                            )
                          : markedDateMoreCustomTextStyle,
                    ),
                  ),
                ),
              ),
            );
          }
        } else {
          //max 5 dots
          if (eventIndex < 5) {
            Widget? widget;

            if (markedDateIconBuilder != null) {
              widget = markedDateIconBuilder(event);
            }

            if (widget != null) {
              tmp.add(widget);
            } else {
              final dot = event.getDot();
              if (dot != null) {
                tmp.add(dot);
              } else if (markedDateWidget != null) {
                tmp.add(markedDateWidget);
              } else {
                tmp.add(defaultMarkedDateWidget);
              }
            }
          }
        }

        eventIndex++;
      });
      return tmp;
    }
    return [];
  }

  TextStyle getDefaultDayStyle(
    bool isSelectable,
    int index,
    bool isSelectedDay,
    bool isToday,
    bool isPrevMonthDay,
    TextStyle? textStyle,
    TextStyle defaultTextStyle,
    bool isNextMonthDay,
    bool isThisMonthDay,
  ) {
    return getStylesFromDefaultStyle(
      isSelectable,
      index,
      isSelectedDay,
      isToday,
      isPrevMonthDay,
      isNextMonthDay,
      textStyle,
      defaultTextStyle,
    );
  }

  getStylesFromDefaultStyle(
    isSelectable,
    index,
    isSelectedDay,
    isToday,
    isPrevMonthDay,
    isNextMonthDay,
    textStyle,
    defaultTextStyle,
  ) {
    if (!isSelectable) {
      return Theme.of(
        context,
      ).textTheme.bodyMedium!.copyWith(color: hideGreyColor);
    } else if ((_localeDate.dateSymbols.WEEKENDRANGE.contains(
          (index - 1 + firstDayOfWeek) % 7,
        )) &&
        !isSelectedDay &&
        !isToday) {
      if (isPrevMonthDay) {
        return Theme.of(
          context,
        ).textTheme.bodyMedium!.copyWith(color: timerTextColor);
      } else if (isNextMonthDay) {
        return Theme.of(
          context,
        ).textTheme.bodyMedium!.copyWith(color: timerTextColor);
      } else if (isSelectable) {
        return Theme.of(
          context,
        ).textTheme.bodyMedium!.copyWith(color: pinkAccent);
      } else {
        return Theme.of(
          context,
        ).textTheme.bodyMedium!.copyWith(color: pinkAccent.withOpacity(0.6));
      }
    } else if (isToday) {
      return Theme.of(
        context,
      ).textTheme.bodyMedium!.copyWith(color: whiteColor);
    } else if (isSelectable && textStyle != null) {
      return textStyle;
    } else {
      return defaultTextStyle;
    }
  }

  TextStyle? getDayStyle(
    bool isSelectable,
    int index,
    bool isSelectedDay,
    bool isToday,
    bool isPrevMonthDay,
    TextStyle? textStyle,
    TextStyle defaultTextStyle,
    bool isNextMonthDay,
    bool isThisMonthDay,
    DateTime now,
  ) {
    // If day is in multiple selection get its style(if available)
    bool isMultipleMarked = widget.multipleMarkedDates?.isMarked(now) ?? false;
    TextStyle? mutipleMarkedTextStyle = widget.multipleMarkedDates
        ?.getTextStyle(now);

    return getDayStyleTheme(
      isSelectedDay,
      isMultipleMarked,
      mutipleMarkedTextStyle,
      isPrevMonthDay,
      isNextMonthDay,
      isSelectable,
      isThisMonthDay,
      index,
      isToday,
    );
  }

  getDayStyleTheme(
    isSelectedDay,
    isMultipleMarked,
    mutipleMarkedTextStyle,
    isPrevMonthDay,
    isNextMonthDay,
    isSelectable,
    isThisMonthDay,
    index,
    isToday,
  ) {
    if (isSelectedDay && widget.selectedDayTextStyle != null) {
      return widget.selectedDayTextStyle;
    } else if (isMultipleMarked) {
      return mutipleMarkedTextStyle;
    } else if ((_localeDate.dateSymbols.WEEKENDRANGE.contains(
          (index - 1 + firstDayOfWeek) % 7,
        )) &&
        !isSelectedDay &&
        isThisMonthDay &&
        !isToday) {
      if (isSelectable) {
        return widget.weekendTextStyle;
      } else {
        return widget.inactiveWeekendTextStyle;
      }
    } else {
      if (!isSelectable) {
        return widget.inactiveDaysTextStyle;
      } else if (isPrevMonthDay) {
        return widget.prevDaysTextStyle;
      } else if (isNextMonthDay) {
        return widget.nextDaysTextStyle;
      } else if (isToday) {
        return widget.todayTextStyle;
      } else {
        widget.daysTextStyle;
      }
    }
  }

  Widget getDayContainer(
    bool isSelectable,
    int index,
    bool isSelectedDay,
    bool isToday,
    bool isPrevMonthDay,
    TextStyle? textStyle,
    TextStyle defaultTextStyle,
    bool isNextMonthDay,
    bool isThisMonthDay,
    DateTime now,
  ) {
    final customDayBuilder = widget.customDayBuilder;

    Widget? dayContainer;
    if (customDayBuilder != null) {
      final appTextStyle = DefaultTextStyle.of(context).style;

      final dayStyle = getDayStyle(
        isSelectable,
        index,
        isSelectedDay,
        isToday,
        isPrevMonthDay,
        textStyle,
        defaultTextStyle,
        isNextMonthDay,
        isThisMonthDay,
        now,
      );

      final styleForBuilder = appTextStyle.merge(dayStyle);

      dayContainer = customDayBuilder(
        isSelectable,
        index,
        isSelectedDay,
        isToday,
        isPrevMonthDay,
        styleForBuilder,
        isNextMonthDay,
        isThisMonthDay,
        now,
      );
    }

    return dayContainer ??
        getDefaultDayContainer(
          isSelectable,
          index,
          isSelectedDay,
          isToday,
          isPrevMonthDay,
          textStyle,
          defaultTextStyle,
          isNextMonthDay,
          isThisMonthDay,
          now,
        );
  }
}
