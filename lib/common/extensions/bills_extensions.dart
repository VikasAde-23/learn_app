import 'package:learn_app/common/enums.dart';

String getPartyDetails(String text, String mobileNumber, String partnerId) {
  return "$text - $partnerId | $mobileNumber";
}

String getPartyDetailsMobile(String text, String partnerId) {
  return "$text - $partnerId";
}

String getPartyType(PartnerType? partnerType) {
  String partnersType = "Farmer";

  switch (partnerType) {
    case PartnerType.buyer:
      partnersType = "Buyer";
      break;

    case PartnerType.transporter:
      partnersType = "Transporter";
      break;

    case PartnerType.trader:
      partnersType = "Trader";
      break;

    case PartnerType.coolie:
      partnersType = "Labor";
      break;

    case PartnerType.seller:
    case PartnerType.ca:
    case PartnerType.partners:
    case PartnerType.none:
      partnersType = "Farmer";
      break;

    default:
      partnersType = "Farmer";
  }

  return partnersType;
}
