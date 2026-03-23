import 'package:learn_app/common/enums.dart';
import 'package:learn_app/common/features/firebase/firestore_helper.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_entity.dart';

// loadPartners()
//Fetches raw data from Firestore Map format
// Converts each item into AddPartnersItemEntity
Future<List<AddPartnersItemEntity>> loadPartners() async {
  // Step 1 Get raw data from Firestore
  final data = await FirestoreHelper.getPartners();

  // Step 2 Create empty list for entities
  List<AddPartnersItemEntity> partners = [];

  // Step 3 Convert each map item -> Entity
  for (var item in data) {
    partners.add(
      AddPartnersItemEntity(
        // uq Firestore document id used for edit&delete
        id: item["id"],

        // Basic details
        initialName: item["initialName"] ?? "",
        fullName: item[ "fullName"] ?? "",
        mobileNumber: item["mobileNumber"] ?? "",
        aadharNumber: item["aadharNumber"] ?? "",

        // Convert opening balance to string ui expects string
        openingBalance: item["openingBalance"].toString(),

        // Address details
        pinCode: item["pinCode"] ?? 0,
        state: item["state"] ?? "",
        district: item["district"] ?? "",
        addressLine1: item["addressLine1"] ?? "",

        // Transport related fields
        vehicleNumber: item["vehicleNumber"] ?? "",
        vehicleType: item["vehicleType"] ?? "",

        // Boolean handling
        isTrader: item["isTrader"] == true,

        // Convert string -> enum
        partnersType: _mapPartnerType(item["partnerType"]),
        profilePicUrl: item["profilePicUrl"] ?? "",
      ),
    );
  }

  // Step 4 Return final list
  return partners;
}

// _mapPartnerType()
// Converts Firestore string -> PartnersType enum
// Ensures type safety across app
// String -> Enum
PartnersType _mapPartnerType(String? type) {
  switch (type) {
    case "buyers":
      return PartnersType.buyers;

    case "sellers":
      return PartnersType.sellers;

    case "transporters":
      return PartnersType.transporters;

    case "labors":
      return PartnersType.labors;

    default:
      return PartnersType.sellers;
  }
}
