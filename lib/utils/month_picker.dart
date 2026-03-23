import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class CustomMonthPicker extends StatefulWidget {
  const CustomMonthPicker(
      {Key? key,
      required this.initialDate,
      required this.firstDate,
      required this.lastDate,
      required this.selectedDayButtonColor,
      this.selectedDayTextStyle,
      required this.onDayPressed,
      required this.calenderType,
      required this.unSelectedDayButtonColor,
      this.yearTextStyle})
      : super(key: key);

  final DateTime initialDate, firstDate, lastDate;
  final Color selectedDayButtonColor;

  final Color unSelectedDayButtonColor;

  final CalenderType calenderType;

  final Function(DateTime)? onDayPressed;

  final TextStyle? selectedDayTextStyle;

  final TextStyle? yearTextStyle;

  @override
  _CustomMonthPickerState createState() => _CustomMonthPickerState();
}

class _CustomMonthPickerState extends State<CustomMonthPicker> {
  late PageController pageController;

  late DateTime selectedDate;

  late int displayedPage;
  bool isYearSelection = false;
  bool isYearSelectionStep = false;

  bool isYearCalenderSelection = false;

  late DateTime _firstDate, _lastDate;

  @override
  void initState() {
    super.initState();
    _init();
  }

  _init() {
    selectedDate = DateTime(widget.initialDate.year, widget.initialDate.month);
    _firstDate = DateTime(widget.firstDate.year, widget.firstDate.month);
    _lastDate = DateTime(widget.lastDate.year, widget.lastDate.month);
    displayedPage = selectedDate.year;
    pageController = PageController(initialPage: displayedPage);
  }

  String _locale(BuildContext context) {
    var locale = Localizations.localeOf(context);
    if (locale == null) {
      return Intl.systemLocale;
    }
    return '${locale.languageCode}_${locale.countryCode}';
  }

  @override
  Widget build(BuildContext context) {
    var localizations = MaterialLocalizations.of(context);
    var locale = _locale(context);

    return SizedBox(
      height: SizeConfig.isTablet
          ? SizeConfig.isPortrait
              ? SizeConfig.safeBlockVertical * 50
              : SizeConfig.safeBlockVertical * 50
          : SizeConfig.safeBlockVertical * 60,
      child: Column(
        children: [
          yearSelector(context, locale),
          const ContentSpaceWidget(),
          Expanded(
              child: PageView.builder(
                  controller: pageController,
                  scrollDirection: Axis.horizontal,
                  onPageChanged: (index) {
                    setState(() {
                      displayedPage = index;
                    });
                  },
                  itemBuilder: (context, page) {
                    return GridView.count(
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: SizeConfig.isTablet ? 4 : 3,
                      childAspectRatio: SizeConfig.isTablet
                          ? SizeConfig.safeBlockHorizontal * 0.3
                          : SizeConfig.safeBlockVertical * 0.3,
                      children: isYearSelection
                          ? isYearCalenderSelection
                              ? List<int>.generate(12, (i) => page * 12 + i)
                                  .map(
                                    (year) => Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: _getYearButton(year, locale),
                                    ),
                                  )
                                  .toList()
                              : List<int>.generate(12, (i) => page * 12 + i)
                                  .map(
                                    (year) => Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: _getYearButton(year, locale),
                                    ),
                                  )
                                  .toList()
                          : List<int>.generate(12, (i) => i + 1)
                              .map((month) => DateTime(page, month))
                              .map(
                                (date) => Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: _getMonthButton(date, locale)),
                              )
                              .toList(),
                    );
                  }))
        ],
      ),
    );
  }

  _getHeaderTextStyle() {
    return Theme.of(context)
        .textTheme
        .displayMedium!
        .copyWith(color: black37Color);
  }

  Widget yearSelector(context, locale) {
    var greyColor;
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
      IconButton(
        icon: Icon(
          Icons.arrow_back_ios,
          size: 18,
          color: blackColor,
        ),
        onPressed: () => pageController.animateToPage(displayedPage - 1,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut),
      ),
      SizedBox(
        width: SizeConfig.blockSizeHorizontal * 4,
      ),
      GestureDetector(
        onTap: () {
          if (!isYearSelectionStep) {
            if (!isYearCalenderSelection) {
              setState(() {
                isYearSelection = true;
                isYearSelectionStep = true;
              });
              pageController.jumpToPage(displayedPage ~/ 12);
            }
          }
        },
        child: isYearSelection
            ? Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                    Text(
                      DateFormat.y(locale).format(DateTime(displayedPage * 12)),
                      style: _getHeaderTextStyle(),
                    ),
                    Text(
                      '-',
                      style: _getHeaderTextStyle(),
                    ),
                    Text(
                      DateFormat.y(locale)
                          .format(DateTime(displayedPage * 12 + 11)),
                      style: _getHeaderTextStyle(),
                    )
                  ])
            : Text(
                DateFormat.y(locale).format(DateTime(displayedPage)),
                style: _getHeaderTextStyle(),
              ),
      ),
      SizedBox(
        width: SizeConfig.blockSizeHorizontal * 4,
      ),
      IconButton(
        icon: Icon(
          Icons.arrow_forward_ios,
          size: 18,
          color: displayedPage >= DateTime.now().year ? greyColor : blackColor,
        ),
        onPressed: () {
          displayedPage >= DateTime.now().year
              ? ""
              : pageController.animateToPage(displayedPage + 1,
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut);
        },
      )
    ]);
  }

  Widget _getMonthButton(final DateTime date, final String locale) {
    VoidCallback callback;
    if (_firstDate == null && _lastDate == null) {
      callback = () {
        selectedDate = DateTime(date.year, date.month, date.day);
        setState(() {});
        widget.onDayPressed!(selectedDate);
      };
    } else if (_firstDate != null &&
        _lastDate != null &&
        _firstDate.compareTo(date) <= 0 &&
        _lastDate.compareTo(date) >= 0) {
      callback = () {
        selectedDate = DateTime(date.year, date.month, date.day);
        setState(() {});
        widget.onDayPressed!(selectedDate);
      };
    } else if (_firstDate != null &&
        _lastDate == null &&
        _firstDate.compareTo(date) <= 0) {
      callback = () {
        selectedDate = DateTime(date.year, date.month, date.day);
        setState(() {});
        widget.onDayPressed!(selectedDate);
      };
    } else if (_firstDate == null &&
        _lastDate != null &&
        _lastDate.compareTo(date) >= 0) {
      callback = () {
        selectedDate = DateTime(date.year, date.month, date.day);
        setState(() {});
        widget.onDayPressed!(selectedDate);
      };
    } else {
      callback = () {};
    }
    return MaterialButton(
      onPressed: callback,
      color: date.month == selectedDate.month && date.year == selectedDate.year
          ? widget.selectedDayButtonColor
          : null,
      textColor: getMonthTextColor(date),
      child: Text(
        DateFormat.MMMM(locale).format(date),
        style: TextStyle(fontSize: widget.selectedDayTextStyle!.fontSize),
        textAlign: TextAlign.center,
      ),
    );
  }

  getMonthTextColor(date) {
    if (date.month == selectedDate.month && date.year == selectedDate.year) {
      return widget.selectedDayTextStyle!.color;
    } else if (date.month == DateTime.now().month &&
        date.year == DateTime.now().year) {
      return null;
    } else if (date.year >= DateTime.now().year &&
        date.month >= DateTime.now().month) {
      return widget.unSelectedDayButtonColor;
    } else {
      return null;
    }
  }

  getYearTextColor(year) {
    if (year == selectedDate.year) {
      return widget.selectedDayTextStyle!.color;
    } else if (year == DateTime.now().year) {
      return null;
    } else if (year > DateTime.now().year) {
      return widget.unSelectedDayButtonColor;
    } else {
      return null;
    }
  }

  Widget _getYearButton(int year, String locale) {
    return MaterialButton(
      onPressed: isYearCalenderSelection
          ? () {
              if (year <= DateTime.now().year) {
                selectedDate = DateTime(year);
                setState(() {});
                widget.onDayPressed!(selectedDate);
              }
            }
          : () {
              if (year <= DateTime.now().year) {
                pageController.jumpToPage(year);
                setState(() {
                  isYearSelection = false;
                  isYearSelectionStep = false;
                });
              }
            },
      color: year == selectedDate.year ? widget.selectedDayButtonColor : null,
      textColor: getYearTextColor(year),
      child: Text(
        DateFormat.y(locale).format(DateTime(year)),
        style: TextStyle(fontSize: widget.selectedDayTextStyle!.fontSize),
      ),
    );
  }
}
