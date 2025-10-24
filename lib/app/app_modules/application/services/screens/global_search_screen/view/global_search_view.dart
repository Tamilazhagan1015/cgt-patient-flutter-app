import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';
import 'package:cgt_aesthetics/app/app_widgets/app_text_fields/app_outlined_text_field_widget/app_outlined_text_field_widget.dart';

class GlobalSearchView extends GetView<GlobalSearchScreenController> {
  const GlobalSearchView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<GlobalSearchScreenController>(
      init: GlobalSearchScreenController(),
      builder: (globalSearchController) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (!didPop) {
              // Add your delay here
              await Future.delayed(Duration(milliseconds: 500));

              // Perform any cleanup or validation
              // Then navigate back
              Get.back();
              // or Navigator.of(context).pop();
            }
          },
          child: Scaffold(
            backgroundColor: AppColor.appBackgroundColor,
            body: SafeArea(
              child: Stack(
                children: [
                  Column(
                    children: [
                      appAppbarWidget(
                        context: context,
                        onBackIconTapAction: () {
                          Timer(Duration(milliseconds: 500), () {
                            Get.back();
                          });
                          // Get.back();
                        },
                        isLeadingIconVisible: true,
                        screenTitle: 'Search All Services',
                        isTrailingIconVisible: false,
                      ),
                      SizedBox(height: 20),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 15),
                        width: screenUtils.width(context: context),
                        // color: Colors.green,
                        decoration: BoxDecoration(
                          color: AppColor.appSecondaryBackgroundColor
                              .withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: appOutlinedTextFieldWidget(
                          autofocus: false,
                          prefixIcon: Image.asset(
                            AppIcons.searchIcon,
                            scale: 4,
                          ),
                          context: context,
                          onChanged: (value) {
                            globalSearchController.searchTreatments(value);
                          },
                          enabledBorderRadius: BorderRadius.circular(8),
                          focusedBorderRadius: BorderRadius.circular(8),
                          enabledBorderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                          focusedBorderSide: BorderSide(
                            color: Colors.transparent,
                          ),
                          hintText: "Search for a Treatment",
                        ),
                      ),
                      SizedBox(height: 20),
                      Expanded(
                        child: Obx(
                          () {
                            if (globalSearchController
                                .filteredTreatments.isEmpty) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.search_off,
                                      size: 50,
                                      color: AppColor.secondaryTextColor,
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      'No services found',
                                      style: TextStyle(
                                        fontFamily: AppFonts.primaryFont,
                                        fontSize: 16,
                                        color: AppColor.primaryTextColor,
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'Try a different search term',
                                      style: TextStyle(
                                        fontFamily: AppFonts.primaryFont,
                                        fontSize: 14,
                                        color: AppColor.secondaryTextColor,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                            return ListView.separated(
                              padding: EdgeInsets.only(bottom: 20),
                              itemCount: globalSearchController
                                  .filteredTreatments.length,
                              separatorBuilder: (context, index) {
                                return SizedBox(height: 20);
                              },
                              itemBuilder: (context, index) {
                                var treatment = globalSearchController
                                    .filteredTreatments[index];
                                return GestureDetector(
                                  onTap: () {
                                    globalSearchController.serviceListCardsTapAction(
                                        treatmentDuration:
                                            treatment.treatmentDuration ?? 0,
                                        treatmentImage: treatment.imageURL ??
                                            "No Image URL",
                                        selectedTreatmentName:
                                            treatment.name ?? "No Name",
                                        treatmentId: treatment.iD ?? 0,
                                        treatmentPrice:
                                            "\$${(treatment.price?.amount ?? 0.00).toStringAsFixed(1)}",
                                        availableInAdvance:
                                            treatment.availableInAdvance ?? 0,
                                        availableInAdvanceType: treatment
                                                .availableInAdvanceDateUnitType
                                                ?.name ??
                                            "");
                                  },
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        top: 12, bottom: 12, left: 10),
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 10),
                                    decoration: BoxDecoration(
                                      color: AppColor.primaryColor
                                          .withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      children: [
                                        appNetworkImageWidget(
                                          fit: BoxFit.cover,
                                          imageUrl: treatment.imageURL ??
                                              "No Image URL",
                                          context: context,
                                          errorWidgetContainerHeight: 100,
                                          errorWidgetContainerWidth: 100,
                                          imageHeight: 100,
                                          imageWidth: 100,
                                        ),
                                        SizedBox(width: 18),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              //  width: MediaQuery.of(context).size.width * 0.7,
                                              width: 185,
                                              // color:
                                              // Colors.green,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  appTextWidget(
                                                    textAlign: TextAlign.start,
                                                    context: context,
                                                    text: treatment.name ??
                                                        "No Name",
                                                    fontWeight: FontWeight.bold,
                                                    textSize: 14,
                                                    maxLines: 2,
                                                  ),
                                                  SizedBox(height: 12),
                                                  RichText(
                                                    textAlign: TextAlign.start,
                                                    text: TextSpan(
                                                      style: TextStyle(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: AppColor
                                                            .primaryTextColor, // Replace with your desired default text color
                                                      ),
                                                      children: [
                                                        const TextSpan(
                                                          text: "Category: ",
                                                        ),
                                                        TextSpan(
                                                          text: treatment
                                                                  .category
                                                                  ?.name ??
                                                              "No Category",
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(height: 6),
                                                  RichText(
                                                    textAlign: TextAlign.start,
                                                    text: TextSpan(
                                                      style: TextStyle(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: AppColor
                                                            .primaryTextColor, // Replace with your desired default text color
                                                      ),
                                                      children: [
                                                        const TextSpan(
                                                          text: "Total Price: ",
                                                        ),
                                                        TextSpan(
                                                          text:
                                                              "\$${(treatment.price?.amount ?? 0.00).toStringAsFixed(0)}",
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(height: 15),
                                            appElevatedButtonWidget2(
                                              buttonHeight: 35,
                                              borderRadius: 4,
                                              horizontalPadding: 20,
                                              context: context,
                                              buttonName: AppStrings.bookNow,
                                              onPressed: () {
                                                globalSearchController.bookNow(
                                                    treatmentDuration: treatment
                                                            .treatmentDuration ??
                                                        0,
                                                    treatmentImage:
                                                        treatment.imageURL ??
                                                            "No Image URL",
                                                    selectedTreatmentName:
                                                        treatment.name ??
                                                            "No Category",
                                                    treatmentId:
                                                        treatment.iD ?? 0,
                                                    treatmentPrice:
                                                        "\$${(treatment.price?.amount ?? 0.00).toStringAsFixed(1)}",
                                                    availableInAdvance: treatment
                                                            .availableInAdvance ??
                                                        0,
                                                    availableInAdvanceType:
                                                        treatment
                                                                .availableInAdvanceDateUnitType
                                                                ?.name ??
                                                            "");
                                              },
                                              textSize: 12.5,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  if (globalSearchController.isLoading.value)
                    Center(
                      heightFactor: 2,
                      child: appLoaderWidget(
                          backgroundColor: AppColor.appBackgroundColor),
                    ),
                  if (Get.put(ServicesListScreenController())
                      .isButtonLoading
                      .value)
                    Center(
                      child: appLoaderWidget(),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
