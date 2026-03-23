extension MaskNumber on String {
  String toMaskedNumber() {
    String maskedNumber = this;
    if (maskedNumber.length >= 10) {
      maskedNumber = "XXXXXX${maskedNumber.substring(6, 10)}";
    }
    return maskedNumber;
  }
}

extension MaskAadharNumber on String {
  String toMaskedAadharNumber() {
    String maskedNumber = this;
    if (maskedNumber.length == 12) {
      maskedNumber = "XXXX XXXX ${maskedNumber.substring(8, 12)}";
    }
    return maskedNumber;
  }
}
