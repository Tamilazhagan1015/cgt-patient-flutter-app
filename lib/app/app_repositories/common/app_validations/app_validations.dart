import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

var appValidations = AppValidations.appValidations;

class AppValidations {
  AppValidations._();

  static final AppValidations appValidations = AppValidations._();

  bool validateEmail({required String email}) {
    var emailRegex = RegularExpression.emailRegex;
    return emailRegex.hasMatch(email);
  }

  bool validateStrongPassword({required String password}) {
    var passwordRegex = RegularExpression.passwordRegex;
    return passwordRegex.hasMatch(password);
  }

  bool validatePhoneNumber({required String usaPhoneNumber}) {
    var usaPhoneNumberRegex = RegularExpression.usaPhoneNumberRegex;
    return usaPhoneNumberRegex.hasMatch(usaPhoneNumber);
  }

  bool validateNormalText({required String normalText}) {
    var normalTextRegex = RegularExpression.normalTextRegex;
    return normalTextRegex.hasMatch(normalText);
  }

  bool validateAge18AndAbove({required String age}) {
    var age18AndAboveRegex = RegularExpression.usaPhoneNumberRegex;
    return age18AndAboveRegex.hasMatch(age);
  }

  bool validateZipcode({required String zipcode}) {
    var usaZipcode = RegularExpression.usaZipCodeRegExp;
    return usaZipcode.hasMatch(zipcode);
  }
}
