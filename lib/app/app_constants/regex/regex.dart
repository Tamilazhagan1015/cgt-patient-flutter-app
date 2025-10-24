class RegularExpression {
  static var emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  static var passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');
  static var usaPhoneNumberRegex = RegExp(r'^(?:\+1[-.\s]?)?\(?\d{3}\)?[-.\s]?\d{3}[-.\s]?\d{4}$');
  static var normalTextRegex = RegExp(r'^[a-zA-Z0-9\s]+$');
  static var age18AndRegExp = RegExp(r'^(1[8-9]|[2-9]\d+)$');
  static var userNameRegExp = RegExp(r"[a-zA-Z\s]");
  static var usaZipCodeRegExp = RegExp(r'^\d{5}$');
}