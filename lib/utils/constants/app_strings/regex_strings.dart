class RegexStrings {
  RegexStrings._();

  // static final RegExp emailRegex = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  static final RegExp emailRegex = RegExp(
  r"^[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$"
);

}
