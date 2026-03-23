import 'package:learn_app/common/enums.dart';

import '../functions/multi_bill_functions.dart';

extension GetEditBillSettingForPartner on PartnersType {
  EditBillDateSetting getEditBillDateSetting() {
    EditBillDateSetting editBillDateSetting = EditBillDateSetting.last30Days;

    if (this == PartnersType.sellers) {
      editBillDateSetting = getBuyBillDateEditSetting();
    } else if (this == PartnersType.buyers) {
      editBillDateSetting = getSellBillDateEditSetting();
    } else {
      editBillDateSetting = getBuyBillDateEditSetting();
    }

    return editBillDateSetting;
  }
}
