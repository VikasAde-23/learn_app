


import 'package:learn_app/common/enums.dart';

extension GetBillDateEditValue on EditBillDateSetting {
  int getBillDateDifference() {
    int _value = 7;
    if (this == EditBillDateSetting.last15Days) {
      _value = 15;
    } else if (this == EditBillDateSetting.last30Days) {
      _value = 30;
    } else if (this == EditBillDateSetting.last180Days) {
      _value = 180;
    }
    return _value;
  }
}