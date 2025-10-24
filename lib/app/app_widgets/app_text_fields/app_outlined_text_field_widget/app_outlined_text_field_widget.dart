import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

Widget appOutlinedTextFieldWidget({
  required BuildContext context,
  TextEditingController? controller,
  String? hintText,
  Widget? suffixIcon,
  bool obscureText = false,
  List<TextInputFormatter>? inputFormatters,
  void Function()? onTap,
  bool readOnly = false,
  FocusNode? focusNode,
  TextInputType? keyboardType,
  double textSize = 14.0,
  int? maxLines = 1,
  int? maxLength,
  String? counterText,
  Widget? counter,
  Key? key,
  Widget? prefixIcon,
  String? hintTextFontFamily,
  String? fontFamily,
  BorderRadius enabledBorderRadius = const BorderRadius.all(Radius. circular(4.0)),
  BorderRadius focusedBorderRadius = const BorderRadius.all(Radius. circular(4.0)),
  BorderSide enabledBorderSide = const BorderSide(),
  BorderSide focusedBorderSide = const BorderSide(),
  void Function(String)? onChanged,
   bool autofocus = false,
}) {
  return Container(
    height: screenUtils.height(context: context) / 20,
    width: screenUtils.width(context: context) / 1.2,
    decoration: BoxDecoration(
      // color: Colors.green,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: TextSelectionThemeData(
          selectionColor: AppColor.primaryColor.withValues(alpha: 0.3),
          // Text selection color
          selectionHandleColor: AppColor.primaryColor, // Color of the selection handle (the bubble)
        ),
      ),
      child: TextFormField(
        key: key,
        maxLength: maxLength,
        maxLines: maxLines,
        onTap: onTap,
        readOnly: readOnly,
        keyboardType: keyboardType,
        focusNode: focusNode,
        obscureText: obscureText,
        autofocus: autofocus,
        textAlign: TextAlign.left,
        textAlignVertical: TextAlignVertical.center,
        style: TextStyle(
          fontFamily: fontFamily,
          fontSize: MediaQuery.textScalerOf(context).scale(textSize),
          fontWeight: FontWeight.w600,
          color: AppColor.primaryTextColor,
        ),
        controller: controller,
        cursorColor: AppColor.primaryColor,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        decoration: InputDecoration(

          prefixIcon: prefixIcon,
          counter: counter,
          counterText: counterText,
          // contentPadding: EdgeInsets.only(top: 20, right: 10),
          contentPadding:
          const EdgeInsets.only(right: 20, top: 2, bottom: 16, left: 20),
          enabledBorder: OutlineInputBorder(
            borderRadius: enabledBorderRadius,
            borderSide: enabledBorderSide,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: focusedBorderRadius,
            borderSide: focusedBorderSide,
          ),
          hintText: hintText,
          hintStyle: TextStyle(
            fontFamily: hintTextFontFamily,
            fontSize: MediaQuery.textScalerOf(context).scale(textSize),
            fontWeight: FontWeight.w600,
            color: AppColor.primaryTextColor.withValues(alpha: 0.3),
          ),
          suffixIcon: suffixIcon,
        ),
      ),
    ),
  );
}