enum TextFieldValidationType { success, error, enable, disable, none }

enum ServiceStatus {
  successful,
  failed,
  noConnectivity,
  creationFailure,
  otpError,
  none,
}

enum LoginFormValidations {
  email,
  password,
  userNotFound,
  wrongPassword,
  userDisabled,
  tooManyRequests,
  networkError,
  unknownError,
  invalidCredential,
  passwordTooShort,
  none,
}

enum RegistrationFormValidations {
  email,
  passwordEmpty,
  passwordTooShort,
  emailAlreadyInUse,
  weakPassword,
  networkError,
  unknownError,
  none,
}

// enum TabsType {
//   partners,
//   none
// }

enum PartnersType {
  sellers,
  buyers,
  transporters,
  traders,
  labors,
  farmers,
  all
}

enum PartnerValidations {
  initialName,
  name,
  mobileNumber,
  aadhar,
  profilePic,
  pinCode,
  state,
  district,
  addressLine1,
  bankAccountNumber,
  ifscCode,
  vehicleType,
  vehicleNumber,
  linkUpi,
  openingBalance,
  noErrors,
  none
}

enum EditBillDateSetting {
  last7Days,
  last15Days,
  last30Days,
  last180Days,
}

enum AddPartnerValidation { addressLine, none }


enum CalenderType { month, year, week, day, custom, all, none }
enum PartnerType {
  seller,
  buyer,
  transporter,
  trader,
  coolie,
  ca,
  partners,
  none
}

enum DateSelectType {
  trade,
  sendProposal,
  demands,
  click,
  cash,
  cashPayment,
  demandPostDate,
  demandArrivalDate,
  none,
}

enum TabsType {
  report,
  partners,
  sellerLedger,
  farmerLedgerView,
  buyerLedgerView,
  traderLedgerView,
  dailyChart,
  payments,
  myPreference,
  subscription,
  customReport,
  billSettings,
  billPdfSettings,
  printSettings,
  rmcReport,
  transporto,
  individualTransporter,
  smartChart,
  notificationsSettings,
  loginAs,
  pdfThemeSettings,
  globalSearch,
  globalSearchTransporter,
  uploadSignature,
  selectBill,
  onoMandi,
  ledgersReport,
  expenses,
  smartChartSales,
  onoCash,
  closeBooks,
  inventoryIn,
  inventoryOut,
  patti,
  tradeBillPdfSettings,
  inventoryPurchaseBill,
  cashApplications,
  cashLoans,
  loanDetails,
  buyerLedger,
  cratesLedger,
  none,
}

enum BillType { buyBill, sellBill, transporto, patti, none }

enum PickImageMode { camera, gallery, none }

enum LocationStatus {
  allowed,
  denied,
  deniedForever,
  isServiceEnabled,
  isServiceDisabled,
  none
}






// enum PartnersType { sellers, buyers, traders, farmers, none }

// enum AddPartnersValidations {
//   partnersType,
//   number,
//   name,
//   shortName,
//   aadhar,
//   openBalance,
//   pincode,
//   state,
//   district,
//   addressLine,
//   phoneNumberLength,
//   none,
// }

// enum MyAddPartnersValidations {
//   partnersType,
//   number,
//   name,
//   shortName,
//   aadhar,
//   openBalance,
//   pincode,
//   state,
//   district,
//   addressLine,
//   phoneNumberLength,
//   none,
// }

// enum PartnerScreenType { seller, buyer }

// enum AddressInputType { pincode, state, district, addressLine }
