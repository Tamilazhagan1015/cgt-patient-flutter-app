import 'package:cgt_aesthetics/app/app_exports/app_exports.dart';

class BotNavBarView extends GetView<BotNavBarController> {
  const BotNavBarView({super.key});

  @override
  Widget build(BuildContext context) {
    var customerName = appPreferences.getCustomerFirstName();
    var isUserLoggedIn = appPreferences.getUserLoggedInStatus();
    debugPrint("customerName: $customerName");
    return GetBuilder<BotNavBarController>(
      builder: (botNavBarController) {
        return Stack(
          children: [
            Scaffold(
              drawerEnableOpenDragGesture: false,
              key: botNavBarController.scaffoldKey,
              drawer: Obx(() {
                return botNavBarController.isProfileLoaded.value
                    ? Drawer(
                        // width: 350,
                        backgroundColor: AppColor.drawerColor,
                        child: Column(
                          children: [
                            SizedBox(
                              height: screenUtils.height(context: context) / 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(width: 20),
                                Expanded(
                                  child: Row(children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: appTextWidget(
                                        textOverflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        letterSpacing: 0.5,
                                        context: context,
                                        // text: "${controller.name.value.isNotEmpty ? controller.name.value : 'Guest'} ${controller.name.value.isNotEmpty ? controller.lastName.value : ''}",
                                        text:
                                            "${(customerName?.isNotEmpty == true) ? customerName : 'Guest'}",
                                        fontFamily: AppFonts.primaryFont,
                                        textColor: AppColor
                                            .appSecondaryBackgroundColor,
                                        fontWeight: FontWeight.bold,
                                        textSize: 20,
                                      ),
                                    ),
                                    if (botNavBarController.isMembership.value == true)
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 3.0),
                                        child: Image.asset(
                                          AppIcons.crownIcon,
                                          color: Colors.yellow.shade900,
                                          height: 17,
                                          width: 17,
                                        ),
                                      ).marginOnly(bottom: 10),
                                  ]),
                                ),
                                SizedBox(width: 10),
                                (isUserLoggedIn ?? false)
                                    ? GestureDetector(
                                        onTap: () {
                                          botNavBarController
                                              .profileIconTapAction();
                                        },
                                        child: Image.asset(
                                          AppIcons.editIcon,
                                          scale: 3.2,
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : SizedBox.shrink(),
                                SizedBox(width: 20),
                              ],
                            ),
                            SizedBox(
                                height:
                                    screenUtils.height(context: context) / 23),
                            ListView.separated(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: (isUserLoggedIn ?? false)
                                  ? botNavBarController.drawerIconsList.length
                                  : botNavBarController.drawerIconsList.length,
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    botNavBarController.drawerListTapAction(
                                        index: index);
                                  },
                                  child: Container(
                                    color: Colors.transparent,
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          botNavBarController
                                              .drawerIconsList[index],
                                          fit: BoxFit.cover,
                                          scale: 4,
                                        ),
                                        SizedBox(width: 10),
                                        appTextWidget(
                                          context: context,
                                          text: botNavBarController
                                              .drawerTitlesList[index],
                                          letterSpacing: 0.5,
                                          textColor: AppColor
                                              .appSecondaryBackgroundColor,
                                          textSize: 16,
                                        ),
                                        Spacer(),
                                        (index == 1)
                                            ? SizedBox.shrink()
                                            // Notification Count UI. If in future they need it uncomment it.
                                            /*Container(
                                            margin: EdgeInsets.only(
                                                top: screenUtils.height(
                                                        context: context) /
                                                    180),
                                            padding: EdgeInsets.only(
                                              left: screenUtils.width(
                                                      context: context) /
                                                  60,
                                              right: screenUtils.width(
                                                      context: context) /
                                                  60,
                                              top: screenUtils.height(
                                                      context: context) /
                                                  280,
                                              bottom: screenUtils.height(
                                                      context: context) /
                                                  280,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(80),
                                              color: AppColor.errorColor,
                                            ),
                                            child: Center(
                                              child: appTextWidget(
                                                letterSpacing: 0.5,
                                                context: context,
                                                text: "1",
                                                textSize: 9,
                                                textColor:
                                                    AppColor.appBackgroundColor,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          )*/
                                            : (index == 0)
                                                ? botNavBarController
                                                        .isDropDownOpened.value
                                                    ? Image.asset(
                                                        AppIcons.arrowUpIcon,
                                                        fit: BoxFit.cover,
                                                        color: AppColor
                                                            .appSecondaryBackgroundColor,
                                                        scale: 3.5,
                                                      )
                                                    : Image.asset(
                                                        AppIcons.dropDownIcon,
                                                        fit: BoxFit.cover,
                                                        color: AppColor
                                                            .appSecondaryBackgroundColor,
                                                        scale: 3.5,
                                                      )
                                                : SizedBox.shrink(),
                                      ],
                                    ).marginOnly(
                                      left:
                                          screenUtils.width(context: context) /
                                              20,
                                      right: (index == 0)
                                          ? screenUtils.width(
                                                  context: context) /
                                              26
                                          : screenUtils.width(
                                                  context: context) /
                                              20,
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (context, index) {
                                if (index == 0 &&
                                    botNavBarController
                                        .isDropDownOpened.value) {
                                  return SizedBox(
                                    height: isIOS
                                        ? screenUtils.height(context: context) /
                                            8
                                        : screenUtils.height(context: context) /
                                            8,
                                    child: Column(
                                      children: [
                                        SizedBox(
                                            height: screenUtils.height(
                                                    context: context) /
                                                45),
                                        GestureDetector(
                                          onTap: () {
                                            botNavBarController
                                                .alleProgramTextButtonTapAction();
                                          },
                                          child: Container(
                                            padding: EdgeInsets.only(
                                              left: screenUtils.width(
                                                      context: context) /
                                                  4.85,
                                            ),
                                            alignment: Alignment.centerLeft,
                                            width: screenUtils.width(
                                                context: context),
                                            child: appTextWidget(
                                              context: context,
                                              text: AppStrings.alleText,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                            height: screenUtils.height(
                                                    context: context) /
                                                40),
                                        GestureDetector(
                                          onTap: () {
                                            botNavBarController
                                                .aspireProgramTextButtonTapAction();
                                          },
                                          child: Container(
                                            padding: EdgeInsets.only(
                                              left: screenUtils.width(
                                                      context: context) /
                                                  4.85,
                                            ),
                                            alignment: Alignment.centerLeft,
                                            width: screenUtils.width(
                                                context: context),
                                            child: appTextWidget(
                                              context: context,
                                              text: AppStrings.aspireText,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                } else {
                                  return SizedBox(
                                      height:
                                          screenUtils.height(context: context) /
                                              35);
                                }
                              },
                            ),
                            Spacer(),
                            GestureDetector(
                              onTap: () {
                                botNavBarController.signOutTextButtonTapAction(
                                    buttonText: (isUserLoggedIn ?? false)
                                        ? AppStrings.signOutText
                                        : AppStrings.login);
                              },
                              child: Container(
                                color: Colors.transparent,
                                child: Row(
                                  children: [
                                    Image.asset(
                                      (isUserLoggedIn ?? false)
                                          ? AppIcons.logoutIcon
                                          : AppIcons.loginIcon,
                                      fit: BoxFit.cover,
                                      scale: 4,
                                    ),
                                    SizedBox(
                                      width:
                                          screenUtils.width(context: context) /
                                              25,
                                    ),
                                    appTextWidget(
                                      context: context,
                                      text: (isUserLoggedIn ?? false)
                                          ? AppStrings.signOutText
                                          : AppStrings.login,
                                      letterSpacing: 0.5,
                                      textColor:
                                          AppColor.appSecondaryBackgroundColor,
                                      textSize: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ).marginSymmetric(
                                horizontal:
                                    screenUtils.width(context: context) / 20),
                            SizedBox(
                              height: screenUtils.height(context: context) / 20,
                            ),
                          ],
                        ),
                      )
                    : Drawer(
                        backgroundColor: AppColor.drawerColor,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: AppColor.loaderWidgetColor,
                            strokeWidth: 2.0,
                          ),
                        ),
                      );
              }),
              backgroundColor: AppColor.appBackgroundColor,
              body: Center(
                child: TabBarView(
                  controller: controller.tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    HomeScreenView(),
                    ServicesListScreenView(),
                    AppointmentsHistoryScreenView(),
                    ProductsScreenView(),
                  ],
                ),
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Container(
                  padding: EdgeInsets.only(
                      bottom: isIOS
                          ? screenUtils.height(context: context) / 38
                          : 0),
                  height:
                      isIOS ? screenUtils.height(context: context) / 10 : 60,
                  decoration: BoxDecoration(
                    // color: AppColor.successColor,
                    border: Border(
                      top: BorderSide(
                        color: AppColor.primaryTextColor.withValues(alpha: 0.4),
                        width: 0.35,
                      ),
                    ),
                  ),
                  child: Obx(
                    () {
                      return TabBar(
                        overlayColor: WidgetStatePropertyAll(
                            AppColor.primaryColor.withValues(alpha: 0.2)),
                        splashBorderRadius: BorderRadius.circular(8),
                        dividerColor: Colors.transparent,
                        onTap: (index) {
                          botNavBarController.botNavBarsIconsTapAction(
                            index: index,
                          );
                        },
                        controller: botNavBarController.tabController,
                        padding: const EdgeInsets.only(top: 10),
                        labelColor: AppColor.primaryColor,
                        unselectedLabelColor:
                            AppColor.primaryTextColor.withValues(alpha: 0.5),
                        labelPadding: const EdgeInsets.all(0),
                        labelStyle: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: AppFonts.primaryFont,
                          fontSize: 11,
                        ),
                        indicatorColor: Colors.transparent,
                        tabs: [
                          Tab(
                            iconMargin: const EdgeInsets.only(bottom: 4),
                            text: AppStrings.botNavBarFirstScreenName,
                            icon: ColorFiltered(
                              colorFilter: ColorFilter.mode(
                                botNavBarController.selectedIndex.value == 0
                                    ? AppColor.primaryColor
                                    : AppColor.primaryTextColor
                                        .withValues(alpha: 0.5),
                                BlendMode.srcIn,
                              ),
                              child: Image.asset(
                                AppIcons.botNavBarFirstIcon,
                                scale: 4.2,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Tab(
                            iconMargin: const EdgeInsets.only(bottom: 4),
                            text: AppStrings.botNavBarSecondScreenName,
                            icon: ColorFiltered(
                              colorFilter: ColorFilter.mode(
                                botNavBarController.selectedIndex.value == 1
                                    ? AppColor.primaryColor
                                    : AppColor.primaryTextColor
                                        .withValues(alpha: 0.5),
                                BlendMode.srcIn,
                              ),
                              child: Image.asset(
                                AppIcons.botNavBarSecondIcon,
                                scale: 4.2,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Tab(
                            iconMargin: const EdgeInsets.only(bottom: 4),
                            text: AppStrings.botNavBarThirdScreenName,
                            icon: ColorFiltered(
                              colorFilter: ColorFilter.mode(
                                botNavBarController.selectedIndex.value == 2
                                    ? AppColor.primaryColor
                                    : AppColor.primaryTextColor
                                        .withValues(alpha: 0.5),
                                BlendMode.srcIn,
                              ),
                              child: Image.asset(
                                AppIcons.botNavBarThirdIcon,
                                scale: 4.2,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Tab(
                            iconMargin: const EdgeInsets.only(bottom: 4),
                            text: AppStrings.productsText,
                            icon: ColorFiltered(
                              colorFilter: ColorFilter.mode(
                                botNavBarController.selectedIndex.value == 3
                                    ? AppColor.primaryColor
                                    : AppColor.primaryTextColor
                                        .withValues(alpha: 0.5),
                                BlendMode.srcIn,
                              ),
                              child: Image.asset(
                                AppIcons.botNavBarForthIcon,
                                scale: 4.2,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
            if (botNavBarController.isLoading.value == true) appLoaderWidget()
          ],
        );
      },
    );
  }
}
