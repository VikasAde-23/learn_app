class UtilsValidations {
  // Validate Email

  static String? validateEmail(String value) {
    if (value.isEmpty) return null;

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegex.hasMatch(value)) {
      return "Please enter a valid email";
    }

    return null;
  }

  // Validate Password

  static String? validatePassword(String value) {
    if (value.isEmpty) return null;

    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }

  // //validate mobile number
  // static String validateMobileNumber(String value) {
  //   if (value.isEmpty) {
  //     return "Mobile number is required";
  //   } else if (value.length < 10) {
  //     return "Please enter 10 digit mobile number";
  //   } else if (value.length > 10) {
  //     return "Mobile number can't be more than 10 digits";
  //   }
  //   return '';
  // }

  //validate otp
  static String validateOTP(String value) {
    if (value.isEmpty) {
      return "OTP is required";
    } else if (value.length < 6) {
      return "Enter valid 6 digit OTP code";
    } else if (value.length > 6) {
      return "OTP can't be more than 6 digits";
    }
    return ''; 
  }

  //validate name
  // static String validateName(String value) {
  //   String trimValue = value.trim();

  //   if (trimValue.isEmpty) {
  //     return "Please enter full name";
  //   } else if (trimValue.length < 2) {
  //     return "Name should be minimum 2 characters";
  //   } else if (trimValue.length > 30) {
  //     return "Name should be maximum 30 characters";
  //   }

  //   return '';
  // }

  static String? validateName(String value) {
    String trimValue = value.trim();

    if (trimValue.isEmpty) {
      return "Please enter full name";
    } else if (trimValue.length < 3) {
      return "Name should be minimum 3 characters";
    } else if (trimValue.length > 30) {
      return "Name should be maximum 30 characters";
    }

    return null;
  }

  // Validate vehicle number
  static String? validateVehicleNumber(String value) {
    String trimValue = value.trim();
    if (value.isEmpty) {
      return 'Vehicle number is required';
    } else if (trimValue.length < 10) {
      return 'Vehicle Number should be min 10 characters';
    } else if (trimValue.length > 15) {
      return 'Vehicle Number should be max 15 characters';
    }

    return null;
  }

  //validate short name
  // static String validateShortName(String value) {
  //   String trimValue = value.trim();

  //   if (trimValue.isEmpty) {
  //     return "Please enter initials";
  //   } else if (trimValue.length < 2) {
  //     return "Initials should be minimum 2 characters";
  //   } else if (trimValue.length > 15) {
  //     return "Initials should be maximum 15 characters";
  //   }

  //   return '';
  // }

  static String? validateShortName(String value) {
    String trimValue = value.trim();

    if (trimValue.isEmpty) {
      return "Please enter initials";
    } else if (trimValue.length < 2) {
      return "Initials should be minimum 2 characters";
    } else if (trimValue.length > 15) {
      return "Initials should be maximum 15 characters";
    }

    return null;
  }

  //validate businessName
  static String validateBusinessName(String value) {
    String trimValue = value.trim();

    if (trimValue.isEmpty) {
      return "Business name is required";
    } else if (trimValue.length < 3) {
      return "Business name must be at least 3 characters";
    } else if (trimValue.length > 50) {
      return "Business name can't be more than 50 characters";
    }

    return '';
  }

  //validate businessType
  static String validateBusinessType(String value) {
    String trimValue = value.trim();

    if (trimValue.isEmpty) {
      return "Business type is required";
    } else if (trimValue.length < 3) {
      return "Business type must be at least 3 characters";
    } else if (trimValue.length > 50) {
      return "Business type can't be more than 50 characters";
    }

    return '';
  }

  //validate pinCode
  static String validatePinCode(String text) {
    int value = int.tryParse(text) ?? 0;

    if (value == 0) {
      return "Pincode is required";
    } else if (text.length > 6) {
      return "Pincode can't be more than 6 digits";
    } else if (text.length < 6) {
      return "Pincode must be 6 digits";
    }

    return '';
  }

  //validate state
  static String validateState(String value) {
    String trimValue = value.trim();

    if (trimValue.isEmpty) {
      return "State is required";
    }

    return '';
  }

  //validate district
  static String validateDistrict(String value) {
    String trimValue = value.trim();

    if (trimValue.isEmpty) {
      return "District is required";
    }

    return '';
  }

  //validate address
  static String validateAddressLine1(String value) {
    String trimValue = value.trim();

    if (trimValue.isEmpty) {
      return "Address is required";
    }

    return '';
  }

  //validate contactName
  static String validateContactName(String value) {
    String trimValue = value.trim();

    if (trimValue.isEmpty) {
      return "Contact name is required";
    } else if (trimValue.length < 3) {
      return "Contact name must be at least 3 characters";
    } else if (trimValue.length > 30) {
      return "Contact name can't be more than 30 characters";
    }

    return '';
  }

  //invalid otp
  static String inValidOtp() {
    return "Entered OTP is invalid or expired";
  }

  //validate aadhar
  // static String validateAadhar(String value) {
  //   if (value.isEmpty) {
  //     return "Aadhar number is required";
  //   } else if (value.length < 12) {
  //     return "Aadhar number must be 12 digits";
  //   } else if (value.length > 12) {
  //     return "Aadhar number can't be more than 12 digits";
  //   }

  //   return '';
  // }

  static String? validateAadhar(String value) {
    if (value.isEmpty) {
      return "Aadhar number is required";
    } else if (value.length < 12) {
      return "Aadhar number must be 12 digits";
    } else if (value.length > 12) {
      return "Aadhar number can't be more than 12 digits";
    }

    return null;
  }

  static String? validateMobileNumber(String value) {
    if (value.isEmpty) {
      return "Mobile number is required";
    } else if (value.length < 10) {
      return "Please enter 10 digit mobile number";
    } else if (value.length > 10) {
      return "Mobile number can't be more than 10 digits";
    }

    return null;
  }
}
