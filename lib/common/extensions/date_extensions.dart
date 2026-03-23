// import 'package:flutter/material.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:learn_app/common/enums.dart';

// extension Conversion on DateTime {
//   String toShortWeekDay() {
//     final DateFormat formatter = DateFormat('EE, dd MMM yyyy');
//     final String formatted = formatter.format(this);
//     return formatted;
//   }

//   bool isSameDay({
//     DateSelectType dateSelectType = DateSelectType.none,
//     CalenderType type = CalenderType.none,
//   }) {
//     int days = difference(DateTime.now()).inDays;
//     if (dateSelectType == DateSelectType.demands && type == CalenderType.day) {
//       days = difference(DateTime.now().add(const Duration(days: 1))).inDays;
//     }
//     if (days == 0) {
//       return true;
//     }
//     return false;
//   }

//   int getLastDayOfMonth() {
//     final DateTime currentDate = this;
//     int lastDay = getMonthDays(currentDate.month, currentDate.year);
//     return lastDay;
//   }

//   getMonthDays(int month, int year) {
//     switch (month) {
//       case 1:
//       case 3:
//       case 5:
//       case 7:
//       case 8:
//       case 10:
//       case 12:
//         return 31;
//       case 4:
//       case 6:
//       case 9:
//       case 11:
//         return 30;
//       case 2:
//         if (year % 4 == 0) {
//           return 29;
//         } else {
//           return 28;
//         }
//     }
//   }
// }


import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:learn_app/common/enums.dart';

extension Conversion on DateTime {
  String toWeekDayMonth() {
    final DateFormat formatter = DateFormat('EEE, dd MMM');
    final String formatted = formatter.format(this);
    return formatted;
  }

  String toPdfDate({bool isLocale = true}) {
    DateFormat formatter = DateFormat('dd-MMM-yyyy');
    if (!isLocale) {
      formatter = DateFormat('dd-MMM-yyyy', 'en');
    }
    final String formatted = formatter.format(this);
    return formatted;
  }

  String toDate() {
    DateFormat formatter = DateFormat('dd-MMM-yy');
    final String formatted = formatter.format(this);
    return formatted;
  }

  String toTime() {
    final DateFormat formatter = DateFormat('hh:mm:ss a');
    final String formatted = formatter.format(this);
    return formatted;
  }

  String toServerFormat() {
    final DateFormat formatter = DateFormat('yyyy-MM-dd', 'en');
    final String formatted = formatter.format(this);
    return formatted;
  }

  DateTime toPreviousDate() {
    final DateTime currentDate = this;
    final DateTime dateTime = currentDate.subtract(const Duration(days: 1));
    return dateTime;
  }

  DateTime toNextDate() {
    final DateTime currentDate = this;
    final DateTime dateTime = currentDate.add(const Duration(days: 1));
    return dateTime;
  }

  DateTime toPreviousMonth() {
    final DateTime currentDate = this;
    final DateTime dateTime =
        DateTime(currentDate.year, currentDate.month - 1, 1);
    return dateTime;
  }

  int getLastDayOfMonth() {
    final DateTime currentDate = this;
    int lastDay = getMonthDays(currentDate.month, currentDate.year);
    return lastDay;
  }

  DateTime toNextMonth() {
    final DateTime currentDate = this;
    final DateTime dateTime =
        DateTime(currentDate.year, currentDate.month + 1, 1);
    return dateTime;
  }

  DateTime toPreviousYear() {
    final DateTime currentDate = this;
    final int year = currentDate.year - 1;
    return DateTime(year, 1, 1);
  }

  DateTime toNextYear() {
    final DateTime currentDate = this;
    final int year = currentDate.year + 1;
    return DateTime(year, 12, 31);
  }

  DateTime findFirstDateOfTheWeek(DateTime dateTime) {
    return dateTime.subtract(Duration(days: dateTime.weekday));
  }

  bool isSameDay(
      {DateSelectType dateSelectType = DateSelectType.none,
      CalenderType type = CalenderType.none}) {
    int days = difference(DateTime.now()).inDays;
    if (dateSelectType == DateSelectType.demands && type == CalenderType.day) {
      days = difference(DateTime.now().add(const Duration(days: 1))).inDays;
    }
    if (days == 0) {
      return true;
    }
    return false;
  }

  DateTime toPreviousWeek() {
    final DateTime currentDate = this;
    final DateTime dateTime = currentDate.subtract(const Duration(days: 7));
    return dateTime;
  }

  DateTime toNextWeek({bool isFilter = false}) {
    final DateTime currentDate = this;
    DateTime dateTime = currentDate.add(const Duration(days: 6));
    if (isFilter && dateTime.isAfter(DateTime.now())) {
      dateTime = DateTime.now();
    }
    return dateTime;
  }

  DateTime findLastDateOfTheWeek(DateTime dateTime) {
    return dateTime
        .add(Duration(days: (DateTime.daysPerWeek - 1) - dateTime.weekday));
  }

  // String toWeekDays() {
  //   String _weekDays = "${findFirstDateOfTheWeek(this).toWeekDayMonth()} "
  //       "- ${findLastDateOfTheWeek(this).toWeekDayMonth()}";
  //   return _weekDays;
  // }

  String toWeekDays(DateTime fromDate, DateTime toDate) {
    String _weekDays = '';
    if (fromDate != toDate) {
      _weekDays = "${fromDate.toPdfDate()} "
          "to ${toDate.toPdfDate()}";
    } else {
      _weekDays = "${findFirstDateOfTheWeek(fromDate).toPdfDate()} "
          "to ${findLastDateOfTheWeek(toDate).toPdfDate()}";
    }
    return _weekDays;
  }

  String toWeekRangeDays() {
    String _weekDays =
        "${findFirstDateOfTheWeekRangePicker(this).toWeekDayMonth()} "
        "to ${findLastDateOfTheWeekRangePicker(this).toWeekDayMonth()}";
    return _weekDays;
  }

  String toWeekRangeFormat() {
    String _weekDays = "${findFirstDateOfTheWeekRangePicker(this).toPdfDate()} "
        "to ${findLastDateOfTheWeekRangePicker(this).toPdfDate()}";
    return _weekDays;
  }

  DateTime findFirstDateOfTheWeekRangePicker(DateTime dateTime) {
    return dateTime.subtract(Duration(days: dateTime.weekday));
  }

  String toWeekRMCRangeDays() {
    String _weekDays = "${getRmcFirstDate(this).toPdfDate()} "
        "to ${getRmcLastDate(getRmcFirstDate(this)).toPdfDate()}";
    return _weekDays;
  }

  DateTime getRmcFirstDate(DateTime dateTime) {
    if (dateTime.weekday <= 4) {
      return dateTime.subtract(Duration(days: dateTime.weekday + 8));
    }
    return dateTime.subtract(Duration(days: dateTime.weekday + 1));
  }

  DateTime getRmcLastDate(DateTime dateTime) {
    return dateTime.add(const Duration(days: 6));
  }

  DateTime getRmcInitialFirstDate() {
    if (weekday <= 4) {
      return subtract(Duration(days: weekday + 8));
    }
    return subtract(Duration(days: weekday + 1));
  }

  DateTime getRmcInitialLastDate() {
    return getRmcInitialFirstDate().add(const Duration(days: 6));
  }

  DateTime findLastDateOfTheWeekRangePicker(DateTime dateTime) {
    return dateTime
        .add(Duration(days: DateTime.daysPerWeek - (dateTime.weekday + 1)));
  }

  String toMonth() {
    final DateFormat formatter = DateFormat('MMMM');
    final String formatted = formatter.format(this);
    return formatted;
  }

  String toYear() {
    final DateFormat formatter = DateFormat('yyyy');
    final String formatted = formatter.format(this);
    return formatted;
  }

  bool isToday() {
    return (year == DateTime.now().year &&
        month == DateTime.now().month &&
        day == DateTime.now().day);
  }

  bool isSameDate(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  String toShortWeekDay() {
    final DateFormat formatter = DateFormat('EE, dd MMM yyyy');
    final String formatted = formatter.format(this);
    return formatted;
  }

  DateTime toDateOnly() {
    return DateTime(year, month, day);
  }
}

String getRmcDateFormat(String date) {
  if (date.isNotEmpty) {
    return DateTime.parse(date).toPdfDate();
  }
  return '';
}

String toDateMonthYear(String date) {
  final DateFormat formatter = DateFormat('dd, MMM, yyyy');
  final String formatted = formatter.format(DateTime.parse(date));
  return formatted;
}

DateTime toDateTime(String date) {
  final DateTime dateTime = DateTime.tryParse(date) ?? DateTime.now();
  return dateTime;
}

String toDeductionFormat(String date) {
  final DateFormat formatter = DateFormat('ddMMyyyy');
  final String formatted = formatter.format(DateTime.parse(date));
  return formatted;
}

String toEnglishDeductionFormat(String date) {
  final DateFormat formatter = DateFormat('ddMMyyyy', "en");
  final String formatted = formatter.format(DateTime.parse(date));
  return formatted;
}

getMonthDays(int month, int year) {
  switch (month) {
    case 1:
    case 3:
    case 5:
    case 7:
    case 8:
    case 10:
    case 12:
      return 31;
    case 4:
    case 6:
    case 9:
    case 11:
      return 30;
    case 2:
      if (year % 4 == 0) {
        return 29;
      } else {
        return 28;
      }
  }
}

//As we are checking few of the features(create,edit,delete) for bills are need's to enabled based on the number of days like 7,15,30
bool isFeatureEnable(String date, int settingsDate) {
  if (date.isNotEmpty) {
    final DateTime currentDate = DateTime.now();
    final DateTime billDate = DateTime.parse(date);
    int diff = currentDate.difference(billDate).inDays;
    if (diff < settingsDate) {
      return true;
    }
  }
  return false;
}

bool isEnabledEditBill(String date) {
  bool _value = false;
  if (date.isNotEmpty) {
    //Due to advance feature changes as we are disabling the edit option for some time
    final DateTime currentDate = DateTime.parse('2024-01-03');
    final DateTime billDate = DateTime.parse(date);
    if (currentDate.isSameDate(billDate)) {
      _value = true;
    } else if (billDate.isAfter(currentDate)) {
      _value = true;
    }
  }
  return _value;
}

String getDateMonthYear(String date, {bool isLocale = true}) {
  if (date.isEmpty) {
    return '';
  } else {
    final DateTime dateTime = DateTime.parse(date);
    DateFormat formatter = DateFormat('dd-MMM-yy');
    if (!isLocale) {
      formatter = DateFormat(
        'dd-MMM-yy',
        'en',
      );
    }
    final String formatted = formatter.format(dateTime);
    return formatted;
  }
}

String getLocaleDMY(
  String date, {
  bool isLocale = true,
}) {
  if (date.isEmpty) {
    return '';
  } else {
    final DateTime dateTime = DateTime.parse(date);
    String enDate = DateFormat.d("en").format(dateTime);
    String monthLocale = DateFormat.MMM().format(dateTime);
    String finalDate = enDate.length > 1 ? enDate : "0" + enDate;
    return "$finalDate-$monthLocale-${dateTime.year.toString().substring(2)}";
  }
}

String getLocaleDMYFormat(DateTime date) {
  String enDate = DateFormat.d("en").format(date);
  String monthLocale = DateFormat.MMM().format(date);
  String finalDate = enDate.length > 1 ? enDate : "0" + enDate;
  return "$finalDate-$monthLocale-${date.year.toString().substring(2)}";
}

String getLocaleDateMonthYear(
  String date,
  String languageKey,
) {
  if (date.isEmpty) {
    return '';
  } else {
    final DateTime dateTime = DateTime.parse(date);
    DateFormat formatter = DateFormat(
      'dd-MMM-yy',
      languageKey.isEmpty ? "en" : languageKey,
    );
    final String formatted = formatter.format(dateTime);
    return formatted;
  }
}

String getLocalePdfDateMonthYear(
  String date,
  String languageKey,
) {
  if (date.isEmpty) {
    return '';
  } else {
    final DateTime dateTime = DateTime.parse(date);
    String enDate = DateFormat.d("en").format(dateTime);
    String monthLocale = DateFormat.MMM(languageKey).format(dateTime);
    String finalDate = enDate.length > 1 ? enDate : "0" + enDate;
    return "$finalDate-$monthLocale-${dateTime.year.toString().substring(2)}";
  }
}

int getFreeTrailDays({
  required String startDate,
  required String endDate,
}) {
  int _days = 0;
  if (startDate.isNotEmpty && endDate.isNotEmpty) {
    final DateTime _endDate = DateTime.parse(endDate);
    _days = daysBetween(DateTime.now(), _endDate);
  }
  return _days;
}

int daysBetween(DateTime from, DateTime to) {
  from = DateTime(from.year, from.month, from.day);
  to = DateTime(to.year, to.month, to.day);
  return (to.difference(from).inHours / 24).round();
}

extension ConverstionTimeStamp on String {
  String toTimeStamp() {
    final String formatted = DateFormat('dd-MMM-yy hh:mm a')
        .format(DateTime.tryParse(this) ?? DateTime.now());
    return formatted;
  }
}

extension GetTime on TimeOfDay {
  String toTimeFormat() {
    String _value = '00:00 AM';
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, hour, minute);
    final format = DateFormat.jm();
    if (hour > 0 || minute > 0) {
      _value = format.format(dt);
    }
    return _value;
  }
}

extension GetTimeFormat on String {
  String toTimeFormat(bool isTime) {
    List list = [];
    if (isNotEmpty) {
      list = split(' ');
    }
    String _value = '';
    if (list.isNotEmpty) {
      if (!isTime) {
        _value = list[1].toString();
      } else {
        _value = list[0].toString();
      }
    }
    return _value;
  }
}

extension DateTimeExtensions on DateTime {
  /// Creates a new date time with the given date but with the time
  /// specified from [time]
  String withTime({int hour = 0, int minute = 0}) {
    DateTime dateTime = DateTime(year, month, day, hour, minute);
    DateFormat dateFormat = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'");
    return dateFormat.format(dateTime);
  }
}

extension GetFromTimeAndToTime on String {
  String toDateTimeWithTime() {
    String _value = '00:00 AM';
    final DateTime dateTime = DateTime.parse(this);
    final dt = DateTime(dateTime.year, dateTime.month, dateTime.day,
        dateTime.hour, dateTime.minute);
    final format = DateFormat.jm();
    if (dt.hour > 0 || dt.minute > 0) {
      _value = format.format(dt);
    }
    return _value;
  }
}

initializeDateLocale(String locale) {
  initializeDateFormatting(locale, null).then((_) => {});
}

extension CheckObDateWithBillDate on DateTime {
  bool toValue({required DateTime billDate}) {
    bool _value = isBefore(billDate);
    if (isSameDate(billDate)) {
      _value = true;
    }
    return _value;
  }
}

extension GetDateTimeFormat on String {
  String getDateTime() {
    DateFormat formatter = DateFormat('dd-MMM-yyyy');
    final DateTime dateTime = formatter.parse(this);
    DateFormat format = DateFormat("yyyy-MM-dd");
    String dateString = format.format(dateTime);

    return dateString;
  }
}

extension GetTimeOfDay on String {
  TimeOfDay getTime() {
    final DateTime dateTime = DateTime.tryParse(this) ?? DateTime.now();
    int hour = dateTime.hour;
    int minute = dateTime.minute;
    TimeOfDay time = TimeOfDay(hour: hour, minute: minute);
    return time;
  }
}

extension GetTimeStampFromTime on TimeOfDay {
  String getTimeStamp(DateTime dateTime) {
    DateTime updatedDatTime =
        DateTime(dateTime.year, dateTime.month, dateTime.day, hour, minute);
    DateFormat dateFormat = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'");
    return dateFormat.format(updatedDatTime);
  }
}

extension GetTimeOfDayFromFomart on String {
  getTimeOfDay() {
    List<String> parts = split(' ');
    List<int> timeParts =
        parts[0].split(':').map((str) => int.parse(str)).toList();
    if (timeParts[0] == 12) {
      timeParts[0] = 0;
    }
    if (parts[1] == 'PM') {
      timeParts[0] = timeParts[0] + 12;
    }
    return TimeOfDay(hour: timeParts[0], minute: timeParts[1]);
  }
}

extension GetDateTime on DateTime {
  DateTime addDateTime(TimeOfDay time) {
    return add(
      Duration(
        hours: time.hour,
        minutes: time.minute,
      ),
    );
  }
}

extension ContactDateWithTime on DateTime {
  String getDateWithTime() {
    String formattedDate = DateFormat('dd-MMM-yyyy hh:mm a').format(this);
    return formattedDate;
  }
}
