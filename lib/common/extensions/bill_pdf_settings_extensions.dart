// import 'package:flutter/services.dart';
// import 'package:learn_app/common/enums.dart';
// import 'package:ono_click/src/mos_products/ono_click/common/enums/enums.dart';
// import 'package:ono_click/src/mos_products/ono_click/common/model/bill_pdf_settings_info_entity.dart';
// import 'package:ono_click/src/mos_products/ono_click/core/api/pdf/bill_pdf_settings_info.dart';
// import 'package:ono_click/src/mos_products/ono_click/core/api/pdf/models/bill_pdf_settings_model.dart';
// import 'package:ono_click/src/mos_products/ono_click/features/bill_pdf_settings/model/bill_pdf_settings_entity.dart';
// import 'package:pdf/pdf.dart';

// extension GetBillPdfSettingsEntity on BillPdfSettingsEntity {
//   BillPdfSettingsEntity toUpdateBillPdfSettings(
//       {String? logoFileName,
//       bool? isEdit,
//       String? primaryColor,
//       String? secondaryColor,
//       String? uploadedLogo,
//       String? userLabel,
//       String? billTypeLabel,
//       bool? isColorThemeTab,
//       bool? signatureStatus,
//       String? mandiName,
//       String? signatureFileName,
//       bool? drawSignature,
//       bool? isSignatureUpload,
//       bool? isSignatureTab,
//       String? uploadedSignature,
//       bool? clearSignature,
//       bool? localizationEnabled,
//       BillType? billType,
//       double? headerFont,
//       double? bodyFont,
//       PageFormat? pageFormat}) {
//     return BillPdfSettingsEntity(
//       isEdit: isEdit ?? this.isEdit,
//       logoFileName: logoFileName ?? this.logoFileName,
//       primaryColor: primaryColor ?? this.primaryColor,
//       secondaryColor: secondaryColor ?? this.secondaryColor,
//       uploadedLogo: uploadedLogo ?? this.uploadedLogo,
//       billTypeLabel: billTypeLabel ?? this.billTypeLabel,
//       userLabel: userLabel ?? this.userLabel,
//       isColorThemeTab: isColorThemeTab ?? this.isColorThemeTab,
//       signatureStatus: signatureStatus ?? this.signatureStatus,
//       mandiName: mandiName ?? this.mandiName,
//       signatureFileName: signatureFileName ?? this.signatureFileName,
//       drawSignature: drawSignature ?? this.drawSignature,
//       isSignatureUpload: isSignatureUpload ?? this.isSignatureUpload,
//       isSignatureTab: isSignatureTab ?? this.isSignatureTab,
//       uploadedSignature: uploadedSignature ?? this.uploadedSignature,
//       clearSignature: clearSignature ?? this.clearSignature,
//       localizationEnabled: localizationEnabled ?? this.localizationEnabled,
//       billType: billType ?? this.billType,
//       headerFont: headerFont ?? this.headerFont,
//       bodyFont: bodyFont ?? this.bodyFont,
//       pageFormat: pageFormat ?? this.pageFormat,
//     );
//   }
// }

// extension GetBillPdfSettingsEntityValues on BillType {
//   String toPrimaryHexColor() {
//     BillPdfSettingsInfoEntity _billPdfSettingsInfoEntity =
//         BillPdfSettingsInfo.getBillPdfSettingsEntity(billType: this);
//     return _billPdfSettingsInfoEntity.primaryHexColor;
//   }

  
// }

// extension GetBillTypeRequest on BillType {
//   String toBillTypeRequest() {
//     String _billType = 'BUY_BILL';
//     if (this == BillType.sellBill) {
//       _billType = 'SELL_BILL';
//     }
//     return _billType;
//   }
// }

// extension GetBillTypeResponse on String {
//   BillType toBillTypeResponse() {
//     BillType _billType = BillType.buyBill;
//     if (this == 'SELL_BILL') {
//       _billType = BillType.sellBill;
//     }
//     return _billType;
//   }
// }

// extension GetComputeBillPdfSettingsModel on BillType {
//   ComputeBillPdfSettingsViewModel computeBillPdfSettingsViewModel() {
//     BillPdfSettingsInfoEntity _billPdfSettingsInfoEntity =
//         BillPdfSettingsInfo.getBillPdfSettingsEntity(billType: this);
//     return ComputeBillPdfSettingsViewModel(
//       pageFormat: _billPdfSettingsInfoEntity.pageFormat,
//       headerSize: _billPdfSettingsInfoEntity.headerFont,
//       bodySize: _billPdfSettingsInfoEntity.bodyFont,
//       primaryHexColor: _billPdfSettingsInfoEntity.primaryHexColor,
//       primaryLightHexColor: _billPdfSettingsInfoEntity.primaryLightHexColor,
//       secondaryHexColor: _billPdfSettingsInfoEntity.secondaryHexColor,
//       primaryColor: _billPdfSettingsInfoEntity.primaryColor,
//       primaryLightColor: _billPdfSettingsInfoEntity.primaryLightColor,
//       secondaryColor: _billPdfSettingsInfoEntity.secondaryColor,
//       logoByteData: _billPdfSettingsInfoEntity.logoByteData,
//       billTypeLabel: _billPdfSettingsInfoEntity.billTypeLabel,
//       userLabel: _billPdfSettingsInfoEntity.userLabel,
//       logoImageByteData: _billPdfSettingsInfoEntity.logoImageByteData,
//       logoUrl: _billPdfSettingsInfoEntity.logoUrl,
//       signatureByteData: _billPdfSettingsInfoEntity.signatureByteData,
//       showSignature: _billPdfSettingsInfoEntity.showSignature,
//       mandiName: _billPdfSettingsInfoEntity.mandiName,
//       signatureUrl: _billPdfSettingsInfoEntity.signatureUrl,
//       localizationEnabled: _billPdfSettingsInfoEntity.localizationEnabled,
//     );
//   }
// }
