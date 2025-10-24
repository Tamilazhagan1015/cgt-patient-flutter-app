import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Widget appUnderlinedTextFieldWidget({
  required BuildContext context,
  List<TextInputFormatter>? inputFormatters,
  TextInputType? keyboardType,
  bool obscureText = false,
  String? hintText,
  TextEditingController? controller,
  void Function(String)? onChanged,
  Widget? suffixIcon,
  Widget? prefixIcon,
  FocusNode? focusNode,
  bool readOnly = false,
  double textSize = 14.0,
  String? fontFamily = AppFonts.primaryFont,
  String? hintTextFontFamily = AppFonts.primaryFont,
  EdgeInsetsGeometry? contentPadding,
  int? maxLines = 1,
  int? maxLength,
  String? counterText,
  Widget? counter,
  TextCapitalization textCapitalization = TextCapitalization.none,
  void Function()? onTap,
  Key? key,
}) {
  return SizedBox(
    height: screenUtils.height(context: context) / 20,
    width: screenUtils.width(context: context),
    // color: Colors.green,
    child: Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: TextSelectionThemeData(
          selectionColor: AppColor.primaryColor.withValues(alpha: 0.3),
          // Text selection color
          selectionHandleColor: AppColor
              .primaryColor, // Color of the selection handle (the bubble)
        ),
      ),
      child: TextFormField(
        key: key,
        onTap: onTap,
        maxLines: maxLines,
        maxLength: maxLength,
        keyboardType: keyboardType,
        style: TextStyle(
          fontSize: MediaQuery.textScalerOf(context).scale(textSize),
          fontFamily: fontFamily,
          color: AppColor.primaryTextColor,
          fontWeight: FontWeight.normal,
        ),
        onChanged: onChanged,
        inputFormatters: inputFormatters,
        readOnly: readOnly,
        obscureText: obscureText,
        cursorColor: AppColor.primaryColor,
        cursorWidth: 1,
        cursorHeight: 20,
        controller: controller,
        focusNode: focusNode,
        textCapitalization: textCapitalization,
        decoration: InputDecoration(
          counter: counter,
          counterText: counterText,
          contentPadding: contentPadding,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: MediaQuery.textScalerOf(context).scale(textSize),
            fontFamily: hintTextFontFamily,
            color: AppColor.primaryTextColor.withValues(alpha: 0.5),
            fontWeight: FontWeight.normal,
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppColor.primaryTextColor.withValues(alpha: 0.4),
              width: 0.5,
            ),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppColor.primaryTextColor.withValues(alpha: 0.4),
              width: 0.5,
            ),
          ),
        ),
      ),
    ),
  );
}
