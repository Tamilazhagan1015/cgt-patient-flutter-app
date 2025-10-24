import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class ServicesListScreenView extends GetView<ServicesListScreenController> {
  const ServicesListScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    var userLoggedIn = appPreferences.getUserLoggedInStatus();
    debugPrint("userLogIn: $userLoggedIn");
    var customerID = appPreferences.getCustomerID();
    debugPrint("customerID: $customerID");
    var customerName = appPreferences.getCustomerFirstName();
    debugPrint("customerName: $customerName");
    return GetBuilder<ServicesListScreenController>(
      init: ServicesListScreenController(),
      builder: (servicesListScreenController) {
        return PopScope(
          canPop: false,
          child: Stack(
            children: [
              Scaffold(
                backgroundColor: AppColor.appBackgroundColor,
                body: SafeArea(
                  child: Column(
                    children: [
                      appAppbarWidget(
                        context: context,
                        onBackIconTapAction: () {
                          // controller.leadingButtonTapAction();
                          Get.toNamed(AppRoutes.appointmentHistoryScreen);
                        },
                        isLeadingIconVisible: false,
                        leadingIcon: Icon(Icons.home_rounded),
                        screenTitle: AppStrings.services,
                        isTrailingIconVisible: false,
                      ),
                      SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(
                            AppRoutes.globalSearchScreen,
                            arguments: [
                              servicesListScreenController
                                  .customerTreatmentsFullList.value,
                            ],
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          width: screenUtils.width(context: context),
                          decoration: BoxDecoration(
                            color: AppColor.appSecondaryBackgroundColor
                                .withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          height: 40,
                          child: Center(
                            child: Row(
                              children: [
                                Image.asset(
                                  AppIcons.searchIcon,
                                  scale: 4,
                                ),
                                SizedBox(width: 12),
                                appTextWidget(
                                  context: context,
                                  text: "Search for a Treatment",
                                  textColor: AppColor
                                      .appSecondaryBackgroundColor
                                      .withValues(alpha: 0.3),
                                  fontWeight: FontWeight.bold,
                                  textSize: 13.5,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      SizedBox(
                        height: 50,
                        child: Obx(
                          () => ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: servicesListScreenController
                                .customerTreatmentDepartmentsList.length,
                            itemBuilder: (context, index) {
                              bool isSelected = servicesListScreenController
                                      .selectedDepartment.value ==
                                  servicesListScreenController
                                      .customerTreatmentDepartmentsList[index]
                                      .category
                                      ?.name;
                              var treatmentDepartmentsList =
                                  servicesListScreenController
                                      .customerTreatmentDepartmentsList[index];
                              return GestureDetector(
                                onTap: () {
                                  servicesListScreenController.selectDepartment(
                                      department: treatmentDepartmentsList
                                              .category?.name ??
                                          "",
                                      categoryId: treatmentDepartmentsList
                                              .category?.iD ??
                                          0);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  child: Center(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8, horizontal: 15),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? AppColor.primaryColor
                                            : AppColor.appBackgroundColor,
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          width: 0.8,
                                          color: isSelected
                                              ? AppColor.primaryColor
                                              : AppColor
                                                  .appSecondaryBackgroundColor
                                                  .withValues(alpha: 0.3),
                                        ),
                                      ),
                                      child: Text(
                                        treatmentDepartmentsList
                                                .category?.name ??
                                            "No Category Name",
                                        style: TextStyle(
                                          fontFamily: AppFonts.primaryFont,
                                          color: isSelected
                                              ? AppColor.appBackgroundColor
                                              : AppColor.primaryTextColor
                                                  .withValues(alpha: 0.3),
                                          fontWeight: isSelected
                                              ? FontWeight.bold
                                              : FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Expanded(
                        child: Obx(
                          () {
                            return Padding(
                              padding: const EdgeInsets.only(
                                  left: 8.0, right: 8.0, top: 15),
                              child: servicesListScreenController
                                          .filteredTreatmentsList.isEmpty &&
                                      servicesListScreenController
                                          .searchQuery.value.isNotEmpty
                                  ? Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                                              color:
                                                  AppColor.secondaryTextColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : GridView.builder(
                                      controller: servicesListScreenController
                                          .scrollController,
                                      padding: EdgeInsets.only(bottom: 40),
                                      physics: BouncingScrollPhysics(),
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 2,
                                        mainAxisSpacing: 2,
                                        // childAspectRatio: 0.65,
                                        mainAxisExtent: 285,
                                      ),
                                      // itemCount: servicesListScreenController
                                      //     .customerTreatmentsList.length,
                                      itemCount: servicesListScreenController
                                          .filteredTreatmentsList.length,

                                      itemBuilder: (context, index) {
                                        // if (index >=
                                        //     servicesListScreenController
                                        //         .customerTreatmentsList.length) {
                                        //   return SizedBox
                                        //       .shrink(); // Prevents accessing out of range
                                        // }
                                        if (index >=
                                            servicesListScreenController
                                                .filteredTreatmentsList
                                                .length) {
                                          return SizedBox.shrink();
                                        }
                                        // var treatmentData =
                                        //     servicesListScreenController
                                        //         .customerTreatmentsList[index];
                                        var treatmentData =
                                            servicesListScreenController
                                                .filteredTreatmentsList[index];
                                        String getImageUrl(
                                            String? treatmentName) {
                                          if (treatmentName == null)
                                            return "No Image URL";
                                          switch (treatmentName) {
                                            case "Vivace + Vivace Ultra Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1TOv2GvgY3XYpT45SIkM0IkIPQJNCzZ1O";
                                            case "Weight Loss Program Consultation":
                                              return "https://drive.google.com/uc?export=view&id=15gANVUYPMd4-L484vvByqNciC8JyllWo";
                                            case "Testosterone Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1vkwK569I8ItxFxpM47OBoipJDgw2U91j";
                                            case "TED Hair Restoration Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1p7avLCagMZzWlSG-fCdfwXmjPhFpi6WJ";
                                            case "Sculptra Consultation":
                                              return "https://drive.google.com/uc?export=view&id=11tf_RTCdWc8JEVfxFyOSaj64GmvRdm3H";
                                            case "Laser Consultation":
                                              return "https://drive.google.com/uc?export=view&id=13922d0A9GdKUi_e486dGGw-LQRphtlyd";
                                            case "Kybella Consultation":
                                              return "https://drive.google.com/uc?export=view&id=193vzw7mqylPEwY3jRbzxrr5LDz5VT2Dh";
                                            case "General Skin Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1k_SbYmZw89c1JfLz6oPT7AJ5gEeG-jd9";
                                            case "Facial Filler Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1dBlZE24yWHXdBz8YUIn96L3TTcJ9W4ZO";
                                            case "Exilis Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1Wp0SafAjHromf-1GCCd0Qs9YLd0rtZ7N";
                                            case "Emsella Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1O_aFxB1PYyYjtI9tKOm5NGACr4CMfzuZ";
                                            case "Emsculpt Neo Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1LIw9MsztfCvZGEjL7LocrrvOGWJ2Soe9";
                                            case "CoolTone Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1WzdbELLEYhbwMwOkAy4bwbZ71qIj_pG0";
                                            case "Coolsculpting Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1xn9nla6vlKdJMfgbIM7_eO0eW3u5I5nX";
                                            case "Botox/Dysport Consultation":
                                              return "https://drive.google.com/uc?export=view&id=1d-HR19CVYb4-Wzhx6sRlotNvdwGPbUlV";
                                            default:
                                              return treatmentData.imageURL ??
                                                  "No Image URL";
                                          }
                                        }

                                        return GestureDetector(
                                          onTap: () {
                                            servicesListScreenController
                                                .serviceListCardsTapAction(
                                                    treatmentDuration: treatmentData
                                                            .treatmentDuration ??
                                                        0,
                                                    treatmentImage:
                                                        // getImageUrl(treatmentData.name),
                                                        treatmentData
                                                                .imageURL ??
                                                            "No Image URL",
                                                    selectedTreatmentName:
                                                        treatmentData.name ??
                                                            "No Category",
                                                    treatmentId:
                                                        treatmentData.iD ?? 0,
                                                    treatmentPrice:
                                                        "\$${(treatmentData.price?.amount ?? 0.00).toStringAsFixed(1)}",
                                                    availableInAdvance:
                                                        treatmentData
                                                                .availableInAdvance ??
                                                            0,
                                                    availableInAdvanceType:
                                                        treatmentData
                                                                .availableInAdvanceDateUnitType
                                                                ?.name ??
                                                            "");
                                          },
                                          child: Card(
                                            color: AppColor.secondaryColor,
                                            elevation: 5,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 8.0,
                                                  right: 8.0,
                                                  top: 10.0),
                                              child:
                                        // SingleChildScrollView(
                                        //         physics:
                                        //             ClampingScrollPhysics(),
                                        //         child:
                                        Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                      child:
                                                          appNetworkImageWidget(
                                                        fit: BoxFit.cover,
                                                        imageUrl: getImageUrl(
                                                            treatmentData.name),
                                                        // treatmentData.imageURL ?? "No Image URL",
                                                        context: context,
                                                        imageHeight: 120,
                                                        // imageHeight:
                                                        //     screenUtils.height(
                                                        //             context:
                                                        //                 context) /
                                                        //         6.2,
                                                        imageWidth:
                                                            screenUtils.width(
                                                                    context:
                                                                        context) /
                                                                2,
                                                        errorWidgetContainerHeight:
                                                            120,
                                                        // screenUtils.height(
                                                        //         context:
                                                        //             context) /
                                                        //     6.2,
                                                        errorWidgetContainerWidth:
                                                            screenUtils.width(
                                                                    context:
                                                                        context) /
                                                                2,
                                                        // errorImageScale: 1.5,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 0,
                                                      // height: screenUtils.height(
                                                      //         context: context) /
                                                      //     50,
                                                    ),
                                                    Container(
                                                      height: 50,
                                                     //  color: Colors.amber,
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      width: screenUtils.width(
                                                              context:
                                                                  context) /
                                                          2.5,
                                                      // color: Colors.green,
                                                      child: appTextWidget(
                                                          context: context,
                                                          text: treatmentData
                                                                  .name ??
                                                              "No SubCategory Name",
                                                          textSize: 13,
                                                          textColor: AppColor
                                                              .primaryTextColor,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontFamily: AppFonts
                                                              .primaryFont,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .visible,
                                                          maxLines: 2,
                                                          textAlign:
                                                              TextAlign.start),
                                                    ),
                                                    SizedBox(
                                                      height: 6,
                                                    ),
                                                    (treatmentData.price?.amount ?? 0.00) == 0 ? SizedBox(height: 15) : appTextWidget(
                                                      context: context,
                                                      text:
                                                          "Price: \$${(treatmentData.price?.amount ?? 0.00).toStringAsFixed(0)}",
                                                      textSize: 12,
                                                      textColor: AppColor
                                                          .primaryTextColor,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontFamily: AppFonts
                                                          .secondaryFont,
                                                    ),
                                                    // SizedBox(
                                                    //   height: screenUtils.height(
                                                    //           context: context) /
                                                    //       50,
                                                    // ),
                                                    SizedBox(
                                                      height: 14,
                                                    ),
                                                    (servicesListScreenController
                                                                .loadingTreatmentId
                                                                .value ==
                                                            treatmentData.iD)
                                                        // servicesListScreenController
                                                        //         .isLoading.value
                                                        ? Transform.scale(
                                                            scale: 0.5,
                                                            child: Container(
                                                              width: screenUtils
                                                                  .width(
                                                                      context:
                                                                          context),
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              // color: Colors.green,
                                                              child:
                                                                  CircularProgressIndicator(
                                                                color: AppColor
                                                                    .appSecondaryBackgroundColor,
                                                              ),
                                                            ),
                                                          )
                                                        : Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 8.0,
                                                                    right: 8.0),
                                                            child:
                                                                appOutlinedButtonWidget(
                                                              borderRadius: 6,
                                                              onPressed: () {
                                                                servicesListScreenController.selectTreatment(
                                                                    treatmentDuration:
                                                                        treatmentData.treatmentDuration ??
                                                                            0,
                                                                    treatmentImage:
                                                                        treatmentData.imageURL ??
                                                                            "No Image URL",
                                                                    selectedTreatmentName:
                                                                        treatmentData.name ??
                                                                            "No Category",
                                                                    treatmentId:
                                                                        treatmentData.iD ??
                                                                            0,
                                                                    treatmentPrice:
                                                                        "\$${(treatmentData.price?.amount ?? 0.00).toStringAsFixed(1)}",
                                                                    availableInAdvance:
                                                                        treatmentData.availableInAdvance ??
                                                                            0,
                                                                    availableInAdvanceType:
                                                                        treatmentData.availableInAdvanceDateUnitType?.name ??
                                                                            "");
                                                              },
                                                              context: context,
                                                              textColor: AppColor
                                                                  .primaryTextColor,
                                                              buttonName:
                                                                  AppStrings
                                                                      .bookNow,
                                                            ),
                                                          ),
                                                  ],
                                                ),
                                           //   ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (appLoadingController.isLoading.value) appLoaderWidget(),
            ],
          ),
        );
      },
    );
  }
}
