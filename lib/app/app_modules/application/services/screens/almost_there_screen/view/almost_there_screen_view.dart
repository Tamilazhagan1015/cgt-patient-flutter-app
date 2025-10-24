import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:intl/intl.dart';

class AlmostThereScreenView extends GetView<AlmostThereScreenController> {
  const AlmostThereScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AlmostThereScreenController>(
      builder: (almostThereScreenController) {
        return Stack(
          children: [
            PopScope(
                canPop: false,
                child: Scaffold(
                  resizeToAvoidBottomInset: true,
                  backgroundColor: AppColor.appBackgroundColor,
                  body: GestureDetector(
                    onTap: () {
                      almostThereScreenController.notesFieldFocusNode.unfocus();
                      FocusScope.of(context).requestFocus(FocusNode());
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.only(bottom: 80),
                            child: Column(
                              children: [
                                SizedBox(
                                    height:
                                        screenUtils.height(context: context) /
                                            20),
                                appAppbarWidget(
                                  isTrailingIconVisible: false,
                                  context: context,
                                  onBackIconTapAction: () {
                                    almostThereScreenController
                                        .backIconTapAction();
                                  },
                                  screenTitle: AppStrings.almostThereAppTitle,
                                ),
                                SizedBox(
                                    height:
                                        screenUtils.height(context: context) /
                                            22),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal:
                                          screenUtils.width(context: context) /
                                              60,
                                      vertical:
                                          screenUtils.height(context: context) /
                                              170,
                                    ),
                                    width: screenUtils.width(context: context) /
                                        1.18,
                                    color: AppColor.appSecondaryBackgroundColor
                                        .withValues(alpha: 0.85),
                                    child: Obx(
                                      () => appTextWidget(
                                        context: context,
                                        text:
                                            "Please complete your booking process within: ${almostThereScreenController.formattedTime}",
                                        textSize: 12,
                                        textColor: AppColor.appBackgroundColor,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    height:
                                        screenUtils.height(context: context) /
                                            35),
                                Card(
                                  margin: EdgeInsets.symmetric(
                                      horizontal:
                                          screenUtils.width(context: context) /
                                              20),
                                  color: AppColor.cardBackgroundColor,
                                  elevation: 6,
                                  shadowColor: AppColor
                                      .appSecondaryBackgroundColor
                                      .withValues(alpha: 0.5),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              child: appNetworkImageWidget(
                                                fit: BoxFit.cover,
                                                imageUrl:
                                                    almostThereScreenController
                                                        .treatmentImage.value,
                                                context: context,
                                                imageHeight: screenUtils.height(
                                                        context: context) /
                                                    8,
                                                imageWidth: screenUtils.width(
                                                        context: context) /
                                                    3.8,
                                                errorWidgetContainerHeight:
                                                    screenUtils.height(
                                                            context: context) /
                                                        8,
                                                errorWidgetContainerWidth:
                                                    screenUtils.width(
                                                            context: context) /
                                                        3.8,
                                                errorImageScale: 1.5,
                                              ),
                                            ),
                                            SizedBox(width: 16),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  width: screenUtils.width(
                                                          context: context) /
                                                      2.05,
                                                  // color: Colors.green,
                                                  child: appTextWidget(
                                                    textOverflow:
                                                        TextOverflow.ellipsis,
                                                    textAlign: TextAlign.left,
                                                    maxLines: 2,
                                                    context: context,
                                                    text:
                                                        almostThereScreenController
                                                            .treatmentName
                                                            .value,
                                                    textSize: 15,
                                                    textColor: AppColor
                                                        .primaryTextColor,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox(
                                                    height: screenUtils.height(
                                                            context: context) /
                                                        80),
                                                treatmentCardDetailsRichTextWidget(
                                                  context: context,
                                                  title: AppStrings
                                                      .treatmentCardTitleAssignedDoctor,
                                                  body: almostThereScreenController
                                                              .isWithAnyAvailableStaffStateSwitchToggleD
                                                              .value ==
                                                          true
                                                      ? AppStrings
                                                          .treatmentCardTitleAssignedAnyAvailableDoctor
                                                      : "${almostThereScreenController.assignedStaffName}",
                                                ),
                                                SizedBox(
                                                    height: screenUtils.height(
                                                            context: context) /
                                                        150),
                                                treatmentCardDetailsRichTextWidget(
                                                  context: context,
                                                  title: AppStrings
                                                      .treatmentCardTitleAssignedDoctorsDate,
                                                  body: DateFormat('MM-dd-yyyy')
                                                      .format(DateTime.parse(
                                                          almostThereScreenController
                                                              .date.value)),
                                                  // body: almostThereScreenController
                                                  //     .date.value,
                                                ),
                                                SizedBox(
                                                    height: screenUtils.height(
                                                            context: context) /
                                                        150),
                                                treatmentCardDetailsRichTextWidget(
                                                  context: context,
                                                  title: AppStrings
                                                      .treatmentCardTitleAssignedDoctorsTime,
                                                  body:
                                                      almostThereScreenController
                                                          .timeWithAMPM.value,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        controller.selectedAddOns.length > 0
                                            ? SizedBox(
                                                height: screenUtils.height(
                                                        context: context) /
                                                    50)
                                            : SizedBox.shrink(),
                                        controller.selectedAddOns.length > 0
                                            ? Container(
                                                padding: EdgeInsets.symmetric(
                                                  // vertical: screenUtils.height(context: context) / 90,
                                                  horizontal: screenUtils.width(
                                                          context: context) /
                                                      30,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: AppColor
                                                      .appBackgroundColor,
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                                child: Row(
                                                  children: [
                                                    appTextWidget(
                                                      context: context,
                                                      text:
                                                          AppStrings.addOnsText,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      textSize: 14.6,
                                                    ),
                                                    Spacer(),
                                                    GestureDetector(
                                                      onTap: () {
                                                        Get.put(StaffSelectionScreenTwoController())
                                                            .showAddOnsDialog(
                                                                context:
                                                                    context);
                                                      },
                                                      child: Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                          vertical: screenUtils
                                                                  .height(
                                                                      context:
                                                                          context) /
                                                              90,
                                                        ),
                                                        color:
                                                            Colors.transparent,
                                                        child: appTextWidget(
                                                          context: context,
                                                          text: AppStrings
                                                              .viewMoreText,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          textSize: 13,
                                                          isUnderlined: true,
                                                          textColor: AppColor
                                                              .appSecondaryBackgroundColor
                                                              .withValues(
                                                                  alpha: 0.5),
                                                          underlineColor: AppColor
                                                              .appSecondaryBackgroundColor
                                                              .withValues(
                                                                  alpha: 0.5),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            : SizedBox.shrink(),
                                        controller.selectedAddOns.length > 0
                                            ? SizedBox(height: 12)
                                            : SizedBox.shrink(),
                                        Obx(() {
                                          return controller
                                                      .selectedAddOns.length >
                                                  0
                                              ? Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal:
                                                          screenUtils.width(
                                                                  context:
                                                                      context) /
                                                              30),
                                                  height: screenUtils.height(
                                                          context: context) /
                                                      20,
                                                  width: screenUtils.width(
                                                      context: context),
                                                  decoration: BoxDecoration(
                                                    color: AppColor
                                                        .appBackgroundColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    border: Border.all(
                                                      color: AppColor
                                                          .appSecondaryBackgroundColor
                                                          .withValues(
                                                              alpha: 0.3),
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Obx(() {
                                                        return Container(
                                                          // color: Colors.green,
                                                          child: appTextWidget(
                                                            context: context,
                                                            textSpans: [
                                                              TextSpan(
                                                                text:
                                                                    "Total Duration: ",
                                                                style:
                                                                    TextStyle(
                                                                  color: AppColor
                                                                      .secondaryTextColor,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: MediaQuery
                                                                          .textScalerOf(
                                                                              context)
                                                                      .scale(
                                                                          13),
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text:
                                                                    "${Get.find<AddOnsScreenController>().totalDuration} mins",
                                                                style:
                                                                    TextStyle(
                                                                  color: AppColor
                                                                      .secondaryTextColor,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontSize: MediaQuery
                                                                          .textScalerOf(
                                                                              context)
                                                                      .scale(
                                                                          13),
                                                                ),
                                                              ),
                                                            ],
                                                            text: '',
                                                          ),
                                                        );
                                                      }),
                                                      Container(
                                                          // color: Colors.green,
                                                          child: Obx(
                                                        () {
                                                          return appTextWidget(
                                                            context: context,
                                                            textSpans: [
                                                              TextSpan(
                                                                text:
                                                                    "Total Price: ",
                                                                style:
                                                                    TextStyle(
                                                                  color: AppColor
                                                                      .secondaryTextColor,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: MediaQuery
                                                                          .textScalerOf(
                                                                              context)
                                                                      .scale(
                                                                          13),
                                                                ),
                                                              ),
                                                              TextSpan(
                                                                text:
                                                                    "\$${Get.find<AddOnsScreenController>().totalPrice.toStringAsFixed(0)}",
                                                                style:
                                                                    TextStyle(
                                                                  color: AppColor
                                                                      .secondaryTextColor,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontSize: MediaQuery
                                                                          .textScalerOf(
                                                                              context)
                                                                      .scale(
                                                                          13),
                                                                ),
                                                              ),
                                                            ],
                                                            text: '',
                                                          );
                                                        },
                                                      )),
                                                    ],
                                                  ),
                                                )
                                              : SizedBox.shrink();
                                        }),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    height:
                                        screenUtils.height(context: context) /
                                            26),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    appTextWidget(
                                      context: context,
                                      text: AppStrings.anyAllergies,
                                      textSize: 14,
                                      textColor: AppColor.primaryTextColor,
                                    ),
                                    SizedBox(
                                        height: screenUtils.height(
                                                context: context) /
                                            30),
                                    Obx(
                                      () => Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                              color:
                                                  AppColor.secondaryTextColor),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 8),
                                          child: Theme(
                                            data: Theme.of(context).copyWith(
                                              textSelectionTheme:
                                                  TextSelectionThemeData(
                                                selectionColor: AppColor
                                                    .primaryColor
                                                    .withValues(alpha: 0.3),
                                                // Text selection color
                                                selectionHandleColor: AppColor
                                                    .primaryColor, // Color of the selection handle (the bubble)
                                              ),
                                            ),
                                            child: TextFormField(
                                              onTap: () {
                                                print(
                                                    "TextFormField tap action");

                                                var accessToken = appPreferences
                                                    .getUserLoggedInStatus();

                                                if (accessToken == null ||
                                                    accessToken == false) {
                                                  // Unfocus to prevent keyboard from showing
                                                  almostThereScreenController
                                                      .notesFieldFocusNode
                                                      .unfocus();

                                                  appLogoutConfirmationDialogWidget(
                                                    context: context,
                                                    content: AppStrings
                                                        .loginToContinue,
                                                    showDismissIcon: true,
                                                    yesBtnName:
                                                        AppStrings.login,
                                                    noBtnName: AppStrings
                                                        .signUpScreenTitleText,
                                                    yesButtonTapAction: () {
                                                      // Save the current arguments
                                                      final currentArgs =
                                                          Get.arguments;
                                                      Get.back();
                                                      // Go to login screen and wait for result
                                                      Get.toNamed(
                                                        AppRoutes.loginScreen,
                                                        arguments: [
                                                          "From Almost There Screen",
                                                        ],
                                                      )?.then((result) {
                                                        if (result == true) {
                                                          // After successful login, navigate back with the same arguments
                                                          Get.offNamed(
                                                              AppRoutes
                                                                  .almostThereScreen,
                                                              arguments:
                                                                  currentArgs);
                                                          Future.delayed(
                                                              Duration(
                                                                  milliseconds:
                                                                      300), () {
                                                            if (Get.isRegistered<
                                                                AlmostThereScreenController>()) {
                                                              final controller =
                                                                  Get.find<
                                                                      AlmostThereScreenController>();
                                                              controller
                                                                      .remainingTime
                                                                      .value =
                                                                  600; // Reset the countdown
                                                              controller.startTimer(
                                                                  context: Get
                                                                      .context!);
                                                            }
                                                          });
                                                        }
                                                      });
                                                    },
                                                    noButtonTapAction: () {
                                                      final currentArgs =
                                                          Get.arguments;
                                                      Get.back();
                                                      // Go to login screen and wait for result
                                                      Get.toNamed(AppRoutes
                                                              .signUpScreen)
                                                          ?.then((result) {
                                                        if (result == true) {
                                                          // After successful login, navigate back with the same arguments
                                                          Get.offNamed(
                                                              AppRoutes
                                                                  .almostThereScreen,
                                                              arguments:
                                                                  currentArgs);
                                                          Future.delayed(
                                                              Duration(
                                                                  milliseconds:
                                                                      300), () {
                                                            if (Get.isRegistered<
                                                                AlmostThereScreenController>()) {
                                                              final controller =
                                                                  Get.find<
                                                                      AlmostThereScreenController>();
                                                              controller
                                                                      .remainingTime
                                                                      .value =
                                                                  600; // Reset the countdown
                                                              controller.startTimer(
                                                                  context: Get
                                                                      .context!);
                                                            }
                                                          });
                                                        }
                                                      });
                                                    },
                                                  );
                                                }
                                                // If logged in, do nothing — focus will proceed normally
                                              },
                                              keyboardType: TextInputType.text,
                                              style: TextStyle(
                                                color:
                                                    AppColor.primaryTextColor,
                                                fontSize: 16,
                                                fontFamily:
                                                    AppFonts.primaryFont,
                                              ),
                                              focusNode:
                                                  almostThereScreenController
                                                      .notesFieldFocusNode,
                                              autofocus: false,
                                              cursorColor:
                                                  AppColor.primaryColor,
                                              controller:
                                                  almostThereScreenController
                                                      .notesFieldController,
                                              maxLines: 3,
                                              maxLength: 250,
                                              decoration: InputDecoration(
                                                border: InputBorder.none,
                                                hintStyle: TextStyle(
                                                  color: AppColor
                                                      .secondaryTextColor,
                                                  fontSize: 12,
                                                  fontFamily:
                                                      AppFonts.primaryFont,
                                                ),
                                                hintText: AppStrings
                                                    .anythingWeShouldKnow,
                                                counterText: "",
                                                // Hide default counter
                                                counter: Text(
                                                  '${almostThereScreenController.charCount}/250',
                                                  style: TextStyle(
                                                    color: AppColor
                                                        .secondaryTextColor,
                                                    fontFamily:
                                                        AppFonts.primaryFont,
                                                    // Use your desired color
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                  ],
                                ).marginSymmetric(
                                    horizontal:
                                        screenUtils.width(context: context) /
                                            19),
                                SizedBox(
                                    height:
                                        screenUtils.height(context: context) /
                                            50),
                                Container(
                                  // color: Colors.green,
                                  height: 25,
                                  child: GestureDetector(
                                    onTap: () {
                                      print("Check Box text tapped");
                                      almostThereScreenController
                                          .notesFieldFocusNode
                                          .unfocus();
                                      FocusScope.of(context)
                                          .requestFocus(FocusNode());
                                      var accessToken = appPreferences
                                          .getUserLoggedInStatus();

                                      // First check: is the user logged in?
                                      if (accessToken == null ||
                                          accessToken == false) {
                                        appLogoutConfirmationDialogWidget(
                                          context: context,
                                          content: AppStrings.loginToContinue,
                                          showDismissIcon: true,
                                          yesBtnName: AppStrings.login,
                                          noBtnName:
                                              AppStrings.signUpScreenTitleText,
                                          yesButtonTapAction: () {
                                            print(
                                                "Check box dialog tap action");
                                            // Save the current arguments
                                            final currentArgs = Get.arguments;
                                            Get.back();
                                            // Go to login screen and wait for result
                                            Get.toNamed(
                                              AppRoutes.loginScreen,
                                              arguments: [
                                                "From Almost There Screen",
                                              ],
                                            )?.then((result) {
                                              if (result == true) {
                                                // After successful login, navigate back with the same arguments
                                                Get.offNamed(
                                                    AppRoutes.almostThereScreen,
                                                    arguments: currentArgs);
                                                Future.delayed(
                                                    Duration(milliseconds: 300),
                                                    () {
                                                  if (Get.isRegistered<
                                                      AlmostThereScreenController>()) {
                                                    final controller = Get.find<
                                                        AlmostThereScreenController>();
                                                    controller.remainingTime
                                                            .value =
                                                        600; // Reset the countdown
                                                    controller.startTimer(
                                                        context: Get.context!);
                                                  }
                                                });
                                              }
                                            });
                                          },
                                          noButtonTapAction: () {
                                            final currentArgs = Get.arguments;
                                            Get.back();
                                            // Go to login screen and wait for result
                                            Get.toNamed(AppRoutes.signUpScreen)
                                                ?.then((result) {
                                              if (result == true) {
                                                // After successful login, navigate back with the same arguments
                                                Get.offNamed(
                                                    AppRoutes.almostThereScreen,
                                                    arguments: currentArgs);
                                                Future.delayed(
                                                    Duration(milliseconds: 300),
                                                    () {
                                                  if (Get.isRegistered<
                                                      AlmostThereScreenController>()) {
                                                    final controller = Get.find<
                                                        AlmostThereScreenController>();
                                                    controller.remainingTime
                                                            .value =
                                                        600; // Reset the countdown
                                                    controller.startTimer(
                                                        context: Get.context!);
                                                  }
                                                });
                                              }
                                            });
                                          },
                                        );
                                      } else {
                                        showCancellationPolicyBottomSheet(
                                            context);
                                      }
                                    },
                                    child: Row(
                                      children: [
                                        SizedBox(
                                            width: screenUtils.width(
                                                    context: context) /
                                                40),
                                        Obx(
                                          () => Checkbox(
                                            value: almostThereScreenController
                                                .isSelected.value,
                                            onChanged: (value) {
                                              almostThereScreenController
                                                  .notesFieldFocusNode
                                                  .unfocus();
                                              var accessToken = appPreferences
                                                  .getUserLoggedInStatus();

                                              // First check: is the user logged in?
                                              if (accessToken == null ||
                                                  accessToken == false) {
                                                appLogoutConfirmationDialogWidget(
                                                  context: context,
                                                  content: AppStrings
                                                      .loginToContinue,
                                                  showDismissIcon: true,
                                                  yesBtnName: AppStrings.login,
                                                  noBtnName: AppStrings
                                                      .signUpScreenTitleText,
                                                  yesButtonTapAction: () async {
                                                    // Save the current arguments
                                                    final currentArgs =
                                                        Get.arguments;

                                                    // Close the current dialog/screen
                                                    Get.back();

                                                    // Navigate to login screen and wait for result
                                                    final result =
                                                        await Get.toNamed(
                                                      AppRoutes.loginScreen,
                                                      arguments: [
                                                        "From Almost There Screen"
                                                      ],
                                                    );

                                                    if (result == true) {
                                                      // After successful login, navigate back with the saved arguments
                                                      Get.offNamed(
                                                        AppRoutes
                                                            .almostThereScreen,
                                                        arguments: currentArgs,
                                                      );

                                                      // Delay to ensure AlmostThereScreen is built
                                                      Future.delayed(
                                                          Duration(
                                                              milliseconds:
                                                                  300), () {
                                                        if (Get.isRegistered<
                                                            AlmostThereScreenController>()) {
                                                          final controller =
                                                              Get.find<
                                                                  AlmostThereScreenController>();
                                                          controller
                                                                  .remainingTime
                                                                  .value =
                                                              600; // Reset countdown
                                                          controller.startTimer(
                                                              context:
                                                                  Get.context!);
                                                        }
                                                      });
                                                    }
                                                  },

                                                  /*yesButtonTapAction: () {
                                                // Save the current arguments
                                                final currentArgs =
                                                    Get.arguments;
                                                Get.back();
                                                // Go to login screen and wait for result
                                                Get.toNamed(
                                                        AppRoutes.loginScreen, arguments: [
                                                  "From Almost There Screen",
                                                ],)
                                                    ?.then((result) {
                                                      Get.put(HomeScreenController()).fetchHomescreen();
                                                  if (result == true) {
                                                    // After successful login, navigate back with the same arguments
                                                    Get.offNamed(
                                                        AppRoutes
                                                            .almostThereScreen,
                                                        arguments: currentArgs);
                                                    Future.delayed(
                                                        Duration(
                                                            milliseconds: 300),
                                                        () {
                                                      if (Get.isRegistered<
                                                          AlmostThereScreenController>()) {
                                                        final controller = Get.find<
                                                            AlmostThereScreenController>();
                                                        controller.remainingTime
                                                                .value =
                                                            600; // Reset the countdown
                                                        controller.startTimer(
                                                            context:
                                                                Get.context!);
                                                      }
                                                    });
                                                  }
                                                });
                                              },*/
                                                  noButtonTapAction: () {
                                                    final currentArgs =
                                                        Get.arguments;
                                                    Get.back();
                                                    // Go to login screen and wait for result
                                                    Get.toNamed(AppRoutes
                                                            .signUpScreen)
                                                        ?.then((result) {
                                                      if (result == true) {
                                                        // After successful login, navigate back with the same arguments
                                                        Get.offNamed(
                                                            AppRoutes
                                                                .almostThereScreen,
                                                            arguments:
                                                                currentArgs);
                                                        Future.delayed(
                                                            Duration(
                                                                milliseconds:
                                                                    300), () {
                                                          if (Get.isRegistered<
                                                              AlmostThereScreenController>()) {
                                                            final controller =
                                                                Get.find<
                                                                    AlmostThereScreenController>();
                                                            controller
                                                                    .remainingTime
                                                                    .value =
                                                                600; // Reset the countdown
                                                            controller.startTimer(
                                                                context: Get
                                                                    .context!);
                                                          }
                                                        });
                                                      }
                                                    });
                                                  },
                                                );
                                              } else {
                                                showCancellationPolicyBottomSheet(
                                                    context);
                                              }
                                            },
                                            activeColor: AppColor.primaryColor,
                                          ),
                                        ),
                                        appTextWidget(
                                          context: context,
                                          text: AppStrings.agreeCancelPolicy,
                                          textSize: 12,
                                          isUnderlined: true,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    height:
                                        screenUtils.height(context: context) /
                                            150),
                                Container(
                                  padding: EdgeInsets.only(
                                      left:
                                          screenUtils.width(context: context) /
                                              20),
                                  alignment: Alignment.centerLeft,
                                  // color: Colors.green,
                                  width: screenUtils.width(context: context),
                                  child: appTextWidget(
                                    context: context,
                                    text: almostThereScreenController
                                        .cancellationPolicyErrorMessage.value,
                                    textAlign: TextAlign.center,
                                    textSize: 11,
                                    textColor: AppColor.errorColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        /*                  appTextButtonWidget(
                        context: context,
                        buttonName: "Sync with calender",
                        onPressed: () {
                          var combined =
                              "${almostThereScreenController.date.value} ${almostThereScreenController.time.value}";
                          var parsedStartTime =
                              DateFormat("yyyy-MM-dd HH:mm:ss").parse(combined);
                          var parsedEndTime =
                              parsedStartTime.add(Duration(minutes: 4));
                          debugPrint("Start Date & Time: $parsedStartTime");
                          debugPrint("End Date & Time: $parsedEndTime");
                          almostThereScreenController.scheduleAppointment(
                            title: '${almostThereScreenController.treatmentName.value} treatment appointment starts in 30 minutes.',
                            description: 'A scheduled ${almostThereScreenController.treatmentName.value} treatment appointment is set to begin in 30 minutes.',
                            startTime: parsedStartTime,
                            endTime: parsedEndTime,
                          );
                        },
                        textColor: Colors.black),*/
                        // SizedBox(
                        //   height: 50,
                        // ),
                      ],
                    ),
                  ),
                  bottomNavigationBar: Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Container(
                      width: screenUtils.width(context: context),
                      height: isIOS
                          ? screenUtils.height(context: context) / 11.5
                          : screenUtils.height(context: context) / 13,
                      padding: EdgeInsets.only(
                        left: screenUtils.width(context: context) / 20,
                        right: screenUtils.width(context: context) / 20,
                        top: screenUtils.width(context: context) / 90,
                        bottom: isIOS
                            ? screenUtils.width(context: context) / 18
                            : screenUtils.width(context: context) / 30,
                      ),
                      child: appElevatedButtonWidget(
                        borderRadius: 5,
                        onPressed: () {
                          almostThereScreenController
                              .almostThereButtonTapAction(context: context);
                        },
                        context: context,
                        children: [
                          appTextWidget(
                            context: context,
                            text: AppStrings.almostThere,
                          ),
                        ],
                        textColor: AppColor.primaryTextColor,
                      ),
                    ),
                  ),
                )),
            if (controller.isLoading.value) appLoaderWidget(),
          ],
        );
      },
    );
  }
}

// Modified bottom sheet function
void showCancellationPolicyBottomSheet(BuildContext context) {
  final almostThereScreenController = Get.find<AlmostThereScreenController>();

  var appointmentCancellationPolicyTitleList = [
    "No-Show Appointment:",
    "Late Cancellation:",
    "Card on File:",
  ];
  var appointmentCancellationPolicyBodyList2 = [
    "\u2022 A “no show” appointment is an appointment that is missed without calling the office ahead of time. This will result in a \$${75} charge per missed appointment.",
    "\u2022 A late cancellation is an appointment that is canceled within 24 hours of the scheduled appointment time. This will result in a \$${50} charge per late cancellation.",
    "\u2022 If you have a card on file your card will be charged at the time of the missed appointment.",
  ];

  var appointmentCancellationPolicyBodyList = [
    "1. We understand that schedules can change and emergencies may occur.",
    "2. By letting us know promptly of any changes, your appointment time can be given to another client.",
    "3. This appointment time will then be given to another client who might otherwise wait weeks to be seen.",
    "4. We ask that all cancellations be made greater than 24 hours in advance of the appointment.",
  ];

  Get.bottomSheet(
    FractionallySizedBox(
      heightFactor: 0.85,
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(Get.context!).size.height * 0.95,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            // Header with close button
            Container(
              padding: EdgeInsets.only(
                top: screenUtils.height(context: context) / 50,
                left: screenUtils.width(context: context) / 20,
                right: screenUtils.width(context: context) / 50,
              ),
              // color: Colors.green,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  appTextWidget(
                      context: context,
                      text: AppStrings.cancellationPolicy,
                      textSize: 18,
                      fontWeight: FontWeight.bold),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
            ),

            // Policy content
            Expanded(
              child: Scrollbar(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                      horizontal: screenUtils.width(context: context) / 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                          height: screenUtils.height(context: context) / 40),
                      SizedBox(
                        // color: Colors.green,
                        width: screenUtils.width(context: context),
                        child: appTextWidget(
                          textAlign: TextAlign.center,
                          context: context,
                          text:
                              "CGT Aesthetics Appointment Cancellation Policy ",
                          fontWeight: FontWeight.bold,
                          fontFamily: AppFonts.primaryFont,
                          textSize: 14,
                        ),
                      ),
                      SizedBox(
                          height: screenUtils.height(context: context) / 30),
                      ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: appointmentCancellationPolicyBodyList.length,
                        itemBuilder: (context, index) {
                          return Container(
                            alignment: Alignment.centerLeft,
                            child: appTextWidget(
                              textAlign: TextAlign.left,
                              context: context,
                              text:
                                  appointmentCancellationPolicyBodyList[index],
                              fontWeight: index == 3
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontFamily: AppFonts.primaryFont,
                              textSize: 13.5,
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(
                              height:
                                  screenUtils.height(context: context) / 50);
                        },
                      ),
                      SizedBox(
                          height: isIOS
                              ? screenUtils.height(context: context) / 80
                              : screenUtils.height(context: context) / 20),
                      ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount:
                            appointmentCancellationPolicyTitleList.length,
                        itemBuilder: (context, index) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              appTextWidget(
                                textAlign: TextAlign.left,
                                context: context,
                                text: appointmentCancellationPolicyTitleList[
                                    index],
                                fontWeight: FontWeight.bold,
                                fontFamily: AppFonts.primaryFont,
                                textSize: 13.5,
                              ),
                              SizedBox(
                                  height: screenUtils.height(context: context) /
                                      60),
                              appTextWidget(
                                textAlign: TextAlign.left,
                                context: context,
                                text: appointmentCancellationPolicyBodyList2[
                                    index],
                                fontWeight: FontWeight.normal,
                                fontFamily: AppFonts.primaryFont,
                                textSize: 13.5,
                              ),
                            ],
                          );
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(
                              height:
                                  screenUtils.height(context: context) / 30);
                        },
                      ),
                      SizedBox(
                          height: isIOS
                              ? screenUtils.height(context: context) / 100
                              : screenUtils.height(context: context) / 25),
                      appTextWidget(
                        textAlign: TextAlign.justify,
                        context: context,
                        text:
                            "As always, we are grateful for your business and hope that we can continue to help you look and feel your best! Please let our staff know if you have any questions or concerns regarding this policy.",
                        fontWeight: FontWeight.normal,
                        fontFamily: AppFonts.primaryFont,
                        textSize: 13.5,
                      ),
                      SizedBox(
                          height: screenUtils.height(context: context) / 30),
                      Container(
                        width: screenUtils.width(context: context),
                        height: 75,
                        padding: EdgeInsets.all(16),
                        color: AppColor.appBackgroundColor,
                        // Ensure background color
                        child: appElevatedButtonWidget(
                          borderRadius: 5,
                          onPressed: () {
                            almostThereScreenController.acceptBtnAction();
                          },
                          context: context,
                          children: [
                            appTextWidget(
                                context: context,
                                text: AppStrings.acceptncontinue)
                          ],
                          textColor: AppColor.primaryTextColor,
                        ),
                      ),
                      SizedBox(
                          height: screenUtils.height(context: context) / 30),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
  );
}
