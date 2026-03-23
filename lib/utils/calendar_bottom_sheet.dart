import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:learn_app/learn_calender/classes/event.dart';
import 'package:learn_app/learn_calender/src/flutter_calendar_carousel.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/extensions/date_extensions.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/buttons.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';
import 'package:learn_app/utils/month_picker.dart';
import 'package:learn_app/utils/toast_message.dart';
import 'package:learn_app/utils/year_picker.dart';

class CalendarBottomSheet {
  show({
    required BuildContext context,
    required Function(Map) onSelectedDate,
    required CalenderType type,
    final DateTime? fromDate,
    final DateTime? toDate,
    final TabsType? tabsType,
    final DateTime? initialDate,
    final DateSelectType dateSelectType = DateSelectType.none,
    final bool isOnoMandi = false,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: transparentColor,
      builder: (context) => Calendar(
        onSelectedDate: onSelectedDate,
        type: type,
        fromDate: fromDate,
        toDate: toDate,
        tabsType: tabsType,
        isOnoMandi: isOnoMandi,
        initialDate: initialDate,
        dateSelectType: dateSelectType,
      ),
    );
  }
}

class Calendar extends StatefulWidget {
  final Function(Map) onSelectedDate;
  final CalenderType type;
  final DateTime? fromDate;
  final DateTime? toDate;
  final TabsType? tabsType;
  final bool isOnoMandi;
  final DateSelectType dateSelectType;
  final DateTime? initialDate;

  const Calendar({
    Key? key,
    required this.onSelectedDate,
    required this.type,
    this.fromDate,
    this.toDate,
    this.initialDate,
    this.tabsType = TabsType.report,
    this.isOnoMandi = false,
    this.dateSelectType = DateSelectType.none,
  }) : super(key: key);

  @override
  _CalendarState createState() => _CalendarState();
}

class _CalendarState extends State<Calendar> {
  late DateTime _toDate;
  late DateTime _fromDate;
  final DateTime _currentDate = DateTime.now();
  bool reSizeBottomSheet = false;
  final List<Set> _filtersList = [];
  int _selectedFilter = 0;
  bool _isStartDate = true;
  bool _isEndDate = false;
  bool isTapped = false;

  @override
  void initState() {
    super.initState();
    _getFiltersList();
    _buildSelectedFilter();
  }

  _buildSelectedFilter() {
    int index = _filtersList.indexWhere(
      (element) => widget.type == element.last,
    );
    if (index != -1) {
      _selectedFilter = _filtersList[index].first;
    }
    _fromDate = widget.fromDate ?? _currentDate;
    _toDate = widget.toDate ?? _currentDate;
  }

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, o) {
        return DraggableScrollableSheet(
          initialChildSize: getBottomSheetSize(),
          minChildSize: getBottomSheetSize(),
          // maxChildSize: 0.87,
          builder: (context, controller) => Container(
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(14.0),
              ),
            ),
            padding: const EdgeInsets.only(top: 16.0),
            child: Scaffold(
              backgroundColor: whiteColor,
              bottomNavigationBar: _buildBottom(),
              body: _buildBody(),
            ),
          ),
        );
      },
    );
  }

  _getUpdateSet() {
    return {
      'fromDate': _fromDate,
      'toDate': _toDate,
      'type': _filtersList[_selectedFilter].last,
    };
  }

  _buildBottom() {
    return BottomBarButton(
      title: "Continue",
      // todo in future will change if we have better solution
      onTap: () {
        if (_filtersList[_selectedFilter].last == CalenderType.custom) {
          _validation();
        } else {
          Navigator.pop(context);
          widget.onSelectedDate(_getUpdateSet());
        }
      },
    );
  }

  // _validation() {
  //   final difference = _toDate.difference(_fromDate).inDays;
  //   if (difference < 0) {
  //     ToastMessage.showToastMessage(
  //       context: context,
  //       text: "Selected 'To Date' can't be less than 'From Date'",
  //     );
  //   } else {
  //     Navigator.pop(context);
  //     widget.onSelectedDate(_getUpdateSet());
  //   }
  // }

  _validation() {
    final difference = _toDate.difference(_fromDate).inDays;
    if (difference < 0) {
      ToastMessage.showToastMessage(
        context: context,
        message: "Selected 'To Date' can't be less than 'From Date'",
      );
    } else {
      Navigator.pop(context);
      widget.onSelectedDate(_getUpdateSet());
    }
  }

  _buildBody() {
    return Padding(
      padding: SizeConfig.isTablet
          ? SizeConfig.isPortrait
                ? const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0)
                : const EdgeInsets.symmetric(horizontal: 16.0)
          : const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildFilterHeaderTitle(_filtersList[_selectedFilter].last),
                _buildClose(),
              ],
            ),
          ),
          if (widget.tabsType == TabsType.customReport)
            Column(
              children: [
                _buildSpaceWidget(),
                _buildFilters(),
                _buildCustomDates(),
                _buildDivider(),
              ],
            )
          else if (widget.tabsType == TabsType.selectBill)
            Column(
              children: [
                _buildSpaceWidget(),
                _buildCustomDates(),
                _buildDivider(),
              ],
            ),
          Expanded(
            child: ListView(
              children: [
                _buildFilterTypeWidget(_filtersList[_selectedFilter].last),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpaceWidget() {
    return const ContentSpaceWidget();
  }

  Widget _buildDivider() {
    return const Divider(thickness: 1.0);
  }

  _buildClose() {
    return InkWell(
      onTap: () => Navigator.pop(context),
      child: const Icon(Icons.close, size: 28.0),
    );
  }

  _buildFilterHeaderTitle(CalenderType calenderType) {
    String text = '';
    // switch (calenderType) {
    //   case CalenderType.month:
    //     text = StaticLocaleKeys.selectMonth.getValue();
    //     break;
    //   case CalenderType.year:
    //     text = StaticLocaleKeys.selectYear.getValue();
    //     break;
    //   case CalenderType.week:
    //     text = StaticLocaleKeys.selectWeek.getValue();
    //     break;
    //   case CalenderType.day:
    //     text = StaticLocaleKeys.selectDate.getValue();
    //     break;
    //   case CalenderType.custom:
    //     text = StaticLocaleKeys.selectDates.getValue();
    //     break;
    //   case CalenderType.all:
    //   case CalenderType.none:
    //     // TODO: Handle this case.
    //     break;
    // }

    switch (calenderType) {
      case CalenderType.month:
        text = "Select Month";
        break;
      case CalenderType.year:
        text = "Select Year";
        break;
      case CalenderType.week:
        text = "Select Week";
        break;
      case CalenderType.day:
        text = "Select Date";
        break;
      case CalenderType.custom:
        text = "Select Dates";
        break;
      default:
        break;
    }
    return Text(text, style: Theme.of(context).textTheme.displayLarge);
  }

  _buildFilterTypeWidget(CalenderType calenderType) {
    Widget widget = const IgnoreWidget();
    switch (calenderType) {
      case CalenderType.month:
        widget = monthCalenderContainer(calenderType);
        break;
      case CalenderType.year:
        widget = yearCalenderContainer(calenderType);
        break;
      case CalenderType.day:
      case CalenderType.week:
      case CalenderType.custom:
        widget = calendarContainer(calenderType);
        break;
      case CalenderType.all:
      case CalenderType.none:
        // TODO: Handle this case.
        break;
    }
    return widget;
  }

  _buildCustomDates() {
    if (_filtersList[_selectedFilter].last == CalenderType.custom) {
      return Column(
        children: [
          const ContentSpaceWidget(),
          SizeConfig.isTablet
              ? buildCustomHeader(context)
              : buildCustomMobileHeader(context),
          const ContentSpaceWidget(),
        ],
      );
    }
    return const IgnoreWidget();
  }

  _getFiltersList() {
    _filtersList.add({0, CalenderType.day});
    _filtersList.add({1, CalenderType.week});
    _filtersList.add({2, CalenderType.month});
    _filtersList.add({3, CalenderType.year});
    _filtersList.add({4, CalenderType.custom});
  }

  _buildFilters() {
    return Row(
      children: List.generate(_filtersList.length, (index) {
        return Expanded(
          child: InkWell(
            onTap: () {
              _onChangedFilter(index);
            },
            child: SizeConfig.isTablet
                ? Row(children: _buildTabletRadio(index))
                : Column(children: _buildMobileRadioButton(index)),
          ),
          flex: 1,
        );
      }),
    );
  }

  List<Widget> _buildTabletRadio(int index) {
    return [
      _buildRadio(index),
      Expanded(child: _buildFilterType(_filtersList[index].last, index)),
    ];
  }

  _buildRadio(int index) {
    return Radio(
      value: index,
      groupValue: _selectedFilter,
      activeColor: headLine2Color,
      onChanged: (value) {
        _onChangedFilter(value);
      },
    );
  }

  List<Widget> _buildMobileRadioButton(int index) {
    return [
      _buildRadio(index),
      _buildFilterType(_filtersList[index].last, index),
    ];
  }

  _onChangedFilter(var value) {
    setState(() {
      _selectedFilter = value;
      _fromDate = _currentDate;
      _toDate = _currentDate;
    });
  }

  buildCustomHeader(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            children: [
              _buildHeaderTitle(title: "From", context: context),
              _buildWidth(),
              _buildFromDate(),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Row(
            children: [
              _buildHeaderTitle(title: "To", context: context),
              _buildWidth(),
              _buildToDate(),
            ],
          ),
        ),
      ],
    );
  }

  _buildWidth() {
    return const SizedBox(width: 10);
  }

  _buildHeight() {
    return const SizedBox(height: 5);
  }

  _buildFromDate() {
    return _buildDateWidget(
      _fromDate.toShortWeekDay(),
      voidCallback: () {
        setState(() {
          _isStartDate = true;
          _isEndDate = false;
        });
      },
    );
  }

  _buildToDate() {
    return _buildDateWidget(
      _toDate.toShortWeekDay(),
      isEndDate: true,
      voidCallback: () {
        setState(() {
          _isStartDate = false;
          _isEndDate = true;
        });
      },
    );
  }

  buildCustomMobileHeader(context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderTitle(title: "From", context: context),
              _buildHeight(),
              _buildFromDate(),
            ],
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderTitle(title: "To", context: context),
              _buildHeight(),
              _buildToDate(),
            ],
          ),
        ],
      ),
    );
  }

  _buildFilterType(CalenderType type, int index) {
    TextStyle textStyle = Theme.of(
      context,
    ).textTheme.headlineMedium!.copyWith(color: filterType);
    if (_selectedFilter == index) {
      textStyle = textStyle.copyWith(color: headLine2Color);
    }
    String text = '';
    // switch (type) {
    //   case CalenderType.month:
    //     text = StaticLocaleKeys.monthly.getValue();
    //     break;
    //   case CalenderType.year:
    //     text = StaticLocaleKeys.yearly.getValue();
    //     break;
    //   case CalenderType.week:
    //     text = StaticLocaleKeys.weekly.getValue();
    //     break;
    //   case CalenderType.day:
    //     text = StaticLocaleKeys.daily.getValue();
    //     break;
    //   case CalenderType.custom:
    //     text = StaticLocaleKeys.custom.getValue();
    //     break;
    //   case CalenderType.all:
    //   case CalenderType.none:
    //     // TODO: Handle this case.
    //     break;
    // }

    switch (type) {
      case CalenderType.month:
        text = "Monthly";
        break;
      case CalenderType.year:
        text = "Yearly";
        break;
      case CalenderType.week:
        text = "Weekly";
        break;
      case CalenderType.day:
        text = "Daily";
        break;
      case CalenderType.custom:
        text = "Custom";
        break;
      default:
        break;
    }
    return GenericTextWithStyle(text: text, textStyle: textStyle);
  }

  _buildHeaderTitle({required String title, required BuildContext context}) {
    TextStyle _textStyle = Theme.of(context).textTheme.displayMedium!;
    return GenericTextWithStyle(
      text: title,
      textStyle: _textStyle.copyWith(color: headLine1Color),
    );
  }

  _buildDateWidget(
    date, {
    bool isEndDate = false,
    required VoidCallback voidCallback,
  }) {
    bool value = true;
    if (isEndDate) {
      value = _isEndDate;
    } else {
      value = _isStartDate;
    }
    return InkWell(
      onTap: voidCallback,
      child: Container(
        width: SizeConfig.isTablet ? 200 : 140,
        decoration: BoxDecoration(
          border: Border.all(color: value ? dateColor : boxBorderColor),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SvgPicture.asset(
              "assets/images/svg/date_icon.svg",
              color: blueFilter,
              height: 20,
            ),
            Padding(
              padding: SizeConfig.isTablet
                  ? const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8)
                  : const EdgeInsets.symmetric(horizontal: 2.0, vertical: 8),
              child: GenericTextWithStyle(
                textAlign: TextAlign.left,
                text: date,
                textStyle: SizeConfig.isTablet
                    ? Theme.of(
                        context,
                      ).textTheme.headlineMedium!.copyWith(color: dateColor)
                    : Theme.of(
                        context,
                      ).textTheme.bodyMedium!.copyWith(color: dateColor),
              ),
            ),
          ],
        ),
      ),
    );
  }

  CalenderType _getSelectedFilterType() {
    return _filtersList[_selectedFilter].last;
  }

  getBottomSheetSize() {
    double size;
    if (SizeConfig.isTablet) {
      if (widget.tabsType == TabsType.customReport) {
        size = 0.85;
      } else {
        size = 0.7;
      }
    } else if (widget.tabsType == TabsType.selectBill) {
      size = 0.6;
    } else {
      if (widget.tabsType == TabsType.customReport) {
        size = 0.7;
      } else {
        size = 0.5;
      }
    }

    if (reSizeBottomSheet) {
      size = 0.6;
    }

    return size;
  }

  Widget monthCalenderContainer(CalenderType calenderType) {
    return CustomMonthPicker(
      firstDate: DateTime(_fromDate.year - 100, 5),
      lastDate: DateTime.now(),
      initialDate: _fromDate,
      unSelectedDayButtonColor: inActiveColor,
      selectedDayButtonColor: headLine2Color,
      selectedDayTextStyle: _getMonthAndYearTextStyle(whiteColor),
      yearTextStyle: _getMonthAndYearTextStyle(black37Color),
      onDayPressed: (date) {
        setState(() {
          _fromDate = date;
        });
      },
      calenderType: calenderType,
    );
  }

  _getMonthAndYearTextStyle(Color color) {
    return Theme.of(context).textTheme.displaySmall!.copyWith(
      color: color,
      fontWeight: FontWeight.w600,
    );
  }

  Widget yearCalenderContainer(CalenderType calenderType) {
    return CustomYearPicker(
      firstDate: DateTime(_fromDate.year - 100, 5),
      lastDate: DateTime.now(),
      initialDate: _fromDate,
      unSelectedDayButtonColor: inActiveColor,
      selectedDayButtonColor: headLine2Color,
      selectedDayTextStyle: _getMonthAndYearTextStyle(whiteColor),
      yearTextStyle: _getMonthAndYearTextStyle(black37Color),
      onDayPressed: (date) {
        setState(() {
          _fromDate = date;
        });
      },
      calenderType: calenderType,
    );
  }

  incrementDecrementCallBack() {
    return _filtersList[_selectedFilter].last == CalenderType.week
        ? (DateTime fromDate, DateTime toDate) {
            _fromDate = fromDate;
            _toDate = toDate;
          }
        : (increment, decrement) {};
  }

  getCalenderTextStyle(Color color) {
    return Theme.of(context).textTheme.headlineMedium!.copyWith(color: color);
  }

  getArrowIcons(IconData iconData) {
    return Icon(iconData, size: 24);
  }

  getChildAspectRatio() {
    if (SizeConfig.isTablet) {
      return 1.0;
    } else {
      return SizeConfig.safeBlockVertical * 0.2;
    }
  }

  Widget calendarContainer(CalenderType calenderType) {
    return CalendarCarousel<Event>(
      onDayPressed: (date, events) {
        setState(() {
          if (_getSelectedFilterType() == CalenderType.custom) {
            if (_isStartDate) {
              _fromDate = date;
              _isStartDate = false;
              _isEndDate = true;
            } else {
              _toDate = date;
            }
          } else {
            _fromDate = date;
          }
        });
      },
      daysTextStyle: getCalenderTextStyle(calendarDateColor),
      showOnlyCurrentMonthDate: true,
      weekdayTextStyle: getCalenderTextStyle(greyTitleColor),
      weekendTextStyle: getCalenderTextStyle(calendarDateColor),
      headerTextStyle: Theme.of(
        context,
      ).textTheme.displayMedium!.copyWith(color: blackGrey),
      leftButtonIcon: getArrowIcons(Icons.arrow_back_ios),
      rightButtonIcon: getArrowIcons(Icons.arrow_forward_ios),
      height: SizeConfig.safeBlockVertical * 65,
      selectedDateTime: _fromDate,
      customGridViewPhysics: const NeverScrollableScrollPhysics(),
      selectedDayTextStyle: getCalenderTextStyle(whiteColor),
      // selectedDayBorderColor: headLine2Color,
      selectedDayButtonColor: headLine2Color,
      todayTextStyle: getCalenderTextStyle(calendarDateColor),
      todayButtonColor: whiteColor,
      minSelectedDate: _getMinSelectedDate(),
      maxSelectedDate: _getMaxSelectedDate(),
      childAspectRatio: getChildAspectRatio(),
      weekSelector: calenderType == CalenderType.week ? true : false,
      customSelector: calenderType == CalenderType.custom ? true : false,
      incrementDecrementPassed: incrementDecrementCallBack(),
      // updateCustomEndDate: customPickerCallBack(),
      headerTitleTouchable: calenderType == CalenderType.custom ? true : false,
      onHeaderPressed: (status) {
        setState(() {
          reSizeBottomSheet = status;
        });
      },
      isEndDateSelectionEnabled: _isEndDate,
      customEndDate: _toDate,
    );
  }

  DateTime _getMinSelectedDate() {
    DateTime _dateTime = _currentDate;
    if (widget.isOnoMandi && widget.type == CalenderType.day) {
      _dateTime = _currentDate;
    } else if (widget.dateSelectType == DateSelectType.demandPostDate ||
        widget.dateSelectType == DateSelectType.demandArrivalDate ||
        widget.dateSelectType == DateSelectType.sendProposal &&
            widget.type == CalenderType.day) {
      _dateTime = _currentDate.subtract(Duration(days: 1));
    } else if ((widget.dateSelectType == DateSelectType.cashPayment) &&
        widget.type == CalenderType.day) {
      _dateTime = widget.initialDate ?? _currentDate;
    } else {
      _dateTime = _currentDate.subtract(const Duration(days: 3600));
    }
    return _dateTime;
  }

  DateTime _getMaxSelectedDate() {
    DateTime _dateTime = _currentDate;
    if (widget.isOnoMandi && widget.type == CalenderType.day) {
      _dateTime = _currentDate.add(const Duration(days: 7));
    } else if (widget.dateSelectType == DateSelectType.sendProposal &&
        widget.type == CalenderType.day) {
      _dateTime = _currentDate.add(const Duration(days: 14));
    } else if (widget.dateSelectType == DateSelectType.demandPostDate &&
        widget.type == CalenderType.day) {
      _dateTime = (widget.initialDate ?? _currentDate).add(Duration(days: 1));
    } else if (widget.dateSelectType == DateSelectType.demandArrivalDate &&
        widget.type == CalenderType.day) {
      _dateTime = (widget.initialDate ?? _currentDate).add(Duration(days: 14));
    }
    // else if (widget.dateSelectType == DateSelectType.demands &&
    //         widget.type == CalenderType.day ||
    //     widget.type == CalenderType.week ||
    //     widget.type == CalenderType.custom) {
    //   _dateTime = _currentDate.add(const Duration(days: 1));
    // }
    else {
      _dateTime = _currentDate.add(const Duration(days: 0));
    }
    return _dateTime;
  }
}
