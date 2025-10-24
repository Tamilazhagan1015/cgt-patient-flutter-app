import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class SignatureSelectionScreenController extends GetxController {
  var name = ''.obs;
  var lastName = ''.obs;
  var initials = ''.obs;
  var fullName = ''.obs;
  var id = 0.obs;
  var isLoading = false.obs;

  var selectedInitialFont = 'Lobster'.obs;
  var selectedFont = 'Lobster'.obs;

  final initialFontTextEditingController = TextEditingController().obs;
  final signatureFontTextEditingController = TextEditingController().obs;

  final initialFontFieldFocusNode = FocusNode().obs;
  final signatureFontFieldFocusNode = FocusNode().obs;

  final initialFontFieldKey = GlobalKey<FormFieldState>().obs;
  final signatureFontFieldKey = GlobalKey<FormFieldState>().obs;

  final fontOptions = {
    'Malvinas Signature': 'Malvinas Signature',
    'Lobster': 'Lobster',
    'Dancing Script': 'Dancing Script',
  };

  @override
  Future<void> onInit() async {
    super.onInit();
    final fetchedFirstName = await appPreferences.getCustomerFirstName();
    debugPrint("Fetched Name: $fetchedFirstName");
    name.value = fetchedFirstName ?? '';

    final fetchedLastName = await appPreferences.getCustomerLastName();
    debugPrint("Fetched Name: $fetchedLastName");
    lastName.value = fetchedLastName ?? '';

    final fetchedUserId = await appPreferences.getCustomerID();
    debugPrint("Fetched ID: $fetchedUserId");
    id.value = fetchedUserId ?? 0;

    final fullNameValue =
        "${fetchedFirstName ?? ''} ${fetchedLastName ?? ''}".trim();
    debugPrint("Full Name: $fullNameValue");
    fullName.value = fullNameValue;

    final initialValue =
        "${(fetchedFirstName?.isNotEmpty ?? false) ? fetchedFirstName![0] : ''}"
        "${(fetchedLastName?.isNotEmpty ?? false) ? fetchedLastName![0] : ''}";
    debugPrint("Initials: $initialValue");
    initials.value = initialValue.toUpperCase();

    initialFontTextEditingController.value.text = initialValue;
    signatureFontTextEditingController.value.text = fullNameValue;
    update();
  }

  void backIconTapAction() {
    Get.back();
  }

  void initialFontDropDownTapAction({required BuildContext context}) {
    Get.bottomSheet(
      Container(
        height: screenUtils.height(context: context) / 3,
        decoration: BoxDecoration(
          color: AppColor.appBackgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: screenUtils.height(context: context) / 35),
            appTextWidget(
              context: context,
              text: "Select your initial style",
              fontWeight: FontWeight.bold,
              textSize: 16,
            ),
            SizedBox(height: screenUtils.height(context: context) / 40),
            Divider(
              height: 0,
              thickness: 0.5,
              indent: screenUtils.width(context: context) / 30,
              endIndent: screenUtils.width(context: context) / 30,
            ),
            SizedBox(height: screenUtils.height(context: context) / 160),
            Wrap(
              spacing: 0,
              children: fontOptions.entries.map((entry1) {
                return ListTile(
                  title: appTextWidget(
                    textAlign: TextAlign.start,
                    context: context,
                    text:
                        initials.value.isNotEmpty ? initials.value : entry1.key,
                    fontWeight: (entry1.value == "Malvinas Signature") ? FontWeight.w800 : FontWeight.w100,
                    fontFamily: entry1.value
                  ),
                  onTap: () {
                    print(entry1.value);
                    selectedInitialFont.value = entry1.value;
                    initialFontTextEditingController.value.text =
                        initials.value.isNotEmpty ? initials.value : entry1.key;
                    Get.back();
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  void signatureFontDropDownTapAction({required BuildContext context}) {
    Get.bottomSheet(
      Container(
        height: screenUtils.height(context: context) / 3,
        decoration: BoxDecoration(
          color: AppColor.appBackgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: screenUtils.height(context: context) / 35),
            appTextWidget(
              context: context,
              text: "Select your signature style",
              fontWeight: FontWeight.bold,
              textSize: 16,
            ),
            SizedBox(height: screenUtils.height(context: context) / 40),
            Divider(
              height: 0,
              thickness: 0.5,
              indent: screenUtils.width(context: context) / 30,
              endIndent: screenUtils.width(context: context) / 30,
            ),
            SizedBox(height: screenUtils.height(context: context) / 160),
            Wrap(
              children: fontOptions.entries.map((entry) {
                return ListTile(
                  title: appTextWidget(
                    textAlign: TextAlign.start,
                    context: context,
                    text:
                        fullName.value.isNotEmpty ? fullName.value : entry.key,
                    fontWeight: (entry.value == "Malvinas Signature") ? FontWeight.w800 : FontWeight.w100,
                    fontFamily: entry.value
                  ),
                  onTap: () {
                    print(entry.value);
                    selectedFont.value = entry.value;
                    signatureFontTextEditingController.value.text =
                        fullName.value.isNotEmpty ? fullName.value : entry.key;
                    Get.back();
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> signatureSelection({
    required BuildContext context,
    required String fonttype,
    required String initials,
    required String initialFontType,
  }) async {
    try {
      isLoading.value = true;
      update();

      final String url = "${ApiConstants.baseUrlCustom}${ApiConstants.customerGetSignatureEndpoint}";
      final Map<String, dynamic> payload = {
        "customerId": id.value.toString(),
        "fontType": fonttype,
        "initials": initials,
        "initialFontType": initialFontType,
      };

      debugPrint("API Endpoint URL: $url");
      debugPrint("Payload: $payload");

      var response = await apiService.simplePostRequest(
        endpoint: url,
        payload: payload,
        successFromJson: (json) {
          debugPrint("API Raw Response: ${json.toString()}");
          appCommonDialogWidget(
            context: context,
            title: AppStrings.signatureScreenSuccessDialogTitleText,
            content: AppStrings.signatureScreenSuccessDialogContentText,
            gotItBtnName: AppStrings.ok,
            gotItButtonTextSize: 15,
            buttonWidth: 80,
            onActionTap: () {
              Get.back();
              Get.back();
            },
          );
          return json;
        },
      );
    } catch (error) {
      debugPrint("Exception: $error");
    } finally {
      isLoading.value = false;
      update();
    }
  }
}
