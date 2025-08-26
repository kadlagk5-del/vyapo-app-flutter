class RegexStrings {
  RegexStrings._();

  // Email: basic RFC-style pattern
  static final RegExp emailRegex = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  );

  // Rejects domains ending with .com.com
  static bool hasDoubleComSuffix(String email) {
    final int atIndex = email.lastIndexOf('@');
    if (atIndex < 0) return false;
    final String domain = email.substring(atIndex + 1).toLowerCase();
    return domain.endsWith('.com.com');
  }

  // Digits-only
  static final RegExp onlyDigits = RegExp(r"^\d+$");

  // Exactly 10 digits
  static final RegExp tenDigitMobile = RegExp(r"^\d{10}$");

  // 10 identical digits (e.g., 0000000000, 1111111111)
  static final RegExp allSameDigit = RegExp(r"^(\d)\1{9}$");

  // Starts with 6-9 and total 10 digits
  static final RegExp startsWithSixToNine = RegExp(r"^[6-9]\d{9}$");

}
