import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class AppointmentCard extends StatelessWidget {
  final String? serviceName;
  final String? staffName;
  final String? date;
  final String? time;
  final String? imageUrl;
  final bool isConsentFormFilled;
  final bool isConsentFormAvailable;
  final void Function()? onConsentFormPendingTap;
  final VoidCallback? onCancelTap;
  final VoidCallback? onDescriptionTap;
  final VoidCallback? onConsentFormTap;

  const AppointmentCard({
    super.key,
    this.serviceName,
    this.staffName,
    this.date,
    this.time,
    this.isConsentFormFilled = false,
    this.isConsentFormAvailable = false,
    this.onCancelTap,
    this.onDescriptionTap,
    this.onConsentFormTap,
    this.imageUrl,
    this.onConsentFormPendingTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.appBackgroundColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: AppColor.appSecondaryBackgroundColor.withValues(alpha: 0.15),
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 8,
          vertical: screenUtils.height(context: context) / 50,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: appNetworkImageWidget(
                    fit: BoxFit.cover,
                    imageUrl: imageUrl ?? '',
                    context: context,
                    imageHeight: 100,
                    imageWidth: 100,
                    errorWidgetContainerHeight: 100,
                    errorWidgetContainerWidth: 100,
                  ),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      alignment: AlignmentDirectional.centerStart,
                      // color: Colors.yellow,
                      width: screenUtils.width(context: context) / 1.9,
                      child: appTextWidget(
                        context: context,
                        text: serviceName ?? "",
                        textSize: 16,
                        textColor: AppColor.primaryTextColor,
                        fontWeight: FontWeight.bold,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      alignment: AlignmentDirectional.centerStart,
                      // color: Colors.yellow,
                      width: screenUtils.width(context: context) / 1.9,
                      child: appTextWidget(
                        textOverflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.start,
                        context: context,
                        textSpans: [
                          TextSpan(
                            text: "Assigned: ",
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.bold,
                              color: AppColor.appSecondaryBackgroundColor,
                              fontFamily: AppFonts.primaryFont,
                            ),
                          ),
                          TextSpan(
                            text: staffName ?? "N/A",
                            style: TextStyle(
                                fontSize: 13.5,
                                color: AppColor.secondaryTextColor,
                                fontFamily: AppFonts.primaryFont,
                                overflow: TextOverflow.ellipsis),
                          ),
                        ],
                        text: '',
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      alignment: AlignmentDirectional.centerStart,
                      // color: Colors.yellow,
                      width: screenUtils.width(context: context) / 1.9,
                      child: appTextWidget(
                        context: context,
                        textSpans: [
                          TextSpan(
                            text: "Date: ",
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.bold,
                              color: AppColor.appSecondaryBackgroundColor,
                              fontFamily: AppFonts.primaryFont,
                            ),
                          ),
                          TextSpan(
                            text: date ?? "N/A",
                            style: TextStyle(
                              fontSize: 13.5,
                              color: AppColor.secondaryTextColor,
                              fontFamily: AppFonts.primaryFont,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                        text: '',
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      alignment: AlignmentDirectional.centerStart,
                      // color: Colors.yellow,
                      width: screenUtils.width(context: context) / 1.9,
                      child: appTextWidget(
                        context: context,
                        textSpans: [
                          TextSpan(
                            text: "Time: ",
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.bold,
                              color: AppColor.appSecondaryBackgroundColor,
                              fontFamily: AppFonts.primaryFont,
                            ),
                          ),
                          TextSpan(
                            text: time ?? "N/A",
                            style: TextStyle(
                              fontSize: 13.5,
                              color: AppColor.secondaryTextColor,
                              fontFamily: AppFonts.primaryFont,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                        text: '',
                      ),
                    ),
                  ],
                ),
              ],
            ),
            isConsentFormAvailable ? SizedBox(height: screenUtils.height(context: context) / 60) : SizedBox.shrink(),
            isConsentFormAvailable
           ? (isConsentFormFilled
                ? GestureDetector(
                    onTap: () {
                      Get.toNamed(
                        AppRoutes.showConsentFormScreen,
                      );
                      // controller.viewAppointmentTapAction();
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: screenUtils.width(context: context) / 3.4),
                      width: screenUtils.width(context: context) / 2.2,
                      decoration: BoxDecoration(
                        color: AppColor.formStatusBackgroundColor,
                        borderRadius:
                            BorderRadius.circular(12), // Rounded corners
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 4),
                        child: Row(
                          children: [
                            Image.asset(
                              AppIcons.formFilled,
                            ),
                            appTextWidget(
                                context: context,
                                textColor: AppColor.formStatusColor,
                                text: AppStrings.consentFormFilled,
                                textSize: 14,
                                isUnderlined: true,
                                underlineColor: AppColor.formStatusColor),
                          ],
                        ),
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: onConsentFormPendingTap,
                    child: Container(
                      margin: EdgeInsets.only(
                          left: screenUtils.width(context: context) / 3.4),
                      width: screenUtils.width(context: context) / 1.98,
                      decoration: BoxDecoration(
                        color: AppColor.secondaryColor,
                        borderRadius:
                            BorderRadius.circular(12), // Rounded corners
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 4),
                        child: Row(
                          children: [
                            Image.asset(
                              AppIcons.formPending,
                            ),
                            appTextWidget(
                                context: context,
                                textColor: AppColor.errorColor,
                                text: AppStrings.consentFormPending,
                                textSize: 14,
                                isUnderlined: true,
                                underlineColor: AppColor.errorColor),
                          ],
                        ),
                      ),
                    ),
                  ))
                : SizedBox.shrink(),
            SizedBox(height: screenUtils.height(context: context) / 35),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Flexible(
                  child: appOutlinedButtonWidget2(
                    horizontalPadding: screenUtils.width(context: context) / 20,
                    buttonHeight: screenUtils.height(context: context) / 21,
                    context: context,
                    buttonName: AppStrings.cancelAppointment,
                    onPressed: onCancelTap,
                    fontFamily: AppFonts.primaryFont,
                    textSize: 11.5,
                  ),
                ),
                SizedBox(
                  width: 8,
                ),
                Flexible(
                  child: appElevatedButtonWidget2(
                    textColor: AppColor.primaryTextColor,
                    context: context,
                    buttonName: "Service Description",
                    onPressed: onDescriptionTap,
                    fontFamily: AppFonts.secondaryFont,
                    textSize: 11.5,
                    horizontalPadding: screenUtils.width(context: context) / 20,
                    buttonHeight: screenUtils.height(context: context) / 21,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
