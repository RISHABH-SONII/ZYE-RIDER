class Validators {
  static String? fullName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your full name.';
    }
    return null;
  }

static String? mobileNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your phone number.';
    } else if (!RegExp(r"^\d+$").hasMatch(value)) {
      return 'Please enter a valid phone number (digits only).';
    }
    return null;
  }
}